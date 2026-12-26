package com.expense.controller;

import java.security.Principal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.expense.entity.Expense;
import com.expense.entity.User;
import com.expense.exception.AppExceptionHandler;
import com.expense.exception.ExpenseNotFound;
import com.expense.service.ExpenseTrackerService;
import com.expense.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class ExpenseTrackerController {

    private final AppExceptionHandler appExceptionHandler;
	
	@Autowired
	private ExpenseTrackerService expenseTrackerService;
	
	
	@Autowired
	private UserService userService;


    ExpenseTrackerController(AppExceptionHandler appExceptionHandler) {
        this.appExceptionHandler = appExceptionHandler;
    }
	
	
	
	
	@GetMapping("/")
	public String LoginPage() {
		return "Login.jsp";
	}
	
	@GetMapping("/Welcome")
	public String WelcomePage() {
		return "Welcome.jsp";
	}
	
	@GetMapping("/Register")
	public String RegisterPage() {
		return "Register.jsp";
	}

	
	@GetMapping("/AddExpense")
	public String AddExpensePage(Model model) {
		model.addAttribute("expense", new Expense());
		return "AddExpense.jsp";
	}
	
	@PostMapping("/Register")
	public String RegisterUser(User user,Model model) {
		user.setUid(null);
		user.setExpenses(null);
		if (userService.emailExists(user.getEmail())) {
		    model.addAttribute("msg", "Email already exists, please use a different email");
		    return "Register.jsp";
		}
		boolean isSaved = userService.save(user);
		
		if(isSaved) {
			model.addAttribute("msg", "User Registered Successfully");
			return "Login.jsp";
		} else {
			model.addAttribute("msg", "Username already exists, please choose a different username");
			return "Register.jsp";
		}
		
	}

//		@PostMapping("/Login")
//		public String loginUser(HttpServletRequest request, Model model) {
//		    String username = request.getParameter("username");
//		    String password = request.getParameter("password");
//
//		    boolean login = userService.login(username, password);
//
//		    if (login) {
//		        // Create a session to maintain logged-in user information
//		        
//		        HttpSession session = request.getSession(true);
//		        session.setAttribute("username", username);
//		        return "Welcome.jsp";
//		    } else {
//		        model.addAttribute("errmsg", "Invalid Username or Password");
//		        return "Login.jsp";
//		    }
//		}
		
		
		@GetMapping("/UpdateExpense")
		public String updateExpensePage(@RequestParam Integer eid, Model model,Principal principal ) {
//			Expense expense = expenseTrackerService.findById(eid);
//			model.addAttribute("exp", expense);
			model.addAttribute("exp", findOwnExpense(eid, principal));
			return "UpdateExpense.jsp";
		}
		
		@PostMapping("/UpdateExpense")
		public String updateExpense(Expense expense, Model model,Principal principal) {
			findOwnExpense(expense.getEid(), principal);
			String message = expenseTrackerService.updateExpense(expense);
			model.addAttribute("msg", message);
			return "Welcome.jsp";
		}
	
	@PostMapping("/AddExpense")
	public String saveExpense(Expense expense , Model model, Principal principal) {
		expense.setEid(null);
		expense.setUser(userService.findByUsername(principal.getName()));
		
		//Perviosuly we are using session for adding expense to loged use
//		String userName = (String) session.getAttribute("username");
//
//		User user = userService.findByUsername(userName);
//
//		expense.setUser(user);

		Integer eid = expenseTrackerService.saveExpense(expense);

		model.addAttribute("msg", "expense added succesfully with id : " + eid);

		return "Welcome.jsp";
	}
		
	
	
	
	
	@PostMapping("/DeleteExpense")   // pehle @GetMapping tha
	public String deleteExpensePage(@RequestParam Integer eid, Model model,Principal principal) {
		findOwnExpense(eid, principal);
		expenseTrackerService.deleteExpense(eid);
	    return "redirect:/ExpenseList";
	}
	
	@GetMapping("/Logout")
	public String logout(HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		if (session != null) {
			session.invalidate(); // Invalidate the session to log out
		}
		
		return "Login.jsp"; // Redirect to login page after logout
	}
	
	@GetMapping("/ExpenseList")
	public String getExpenseByUser(Model model, Principal principal) {
		User user =userService.findByUsername(principal.getName());
//		HttpSession session = request.getSession(false);
//		String userName =  (String) session.getAttribute("username");
//		User user = userService.findByUsername(userName);
		model.addAttribute("exps", user.getExpenses());
		return "ExpenseList.jsp";
	}
	
	// Returns the expense only if it belongs to the logged-in user
	 private Expense findOwnExpense(Integer eid, Principal principal) {
	        Expense expense = expenseTrackerService.findById(eid);

	        if (!expense.getUser().getUsername().equals(principal.getName())) {
	            throw new ExpenseNotFound("Expense not found");
	        }
	        return expense;
	    }
	
}
	
	

