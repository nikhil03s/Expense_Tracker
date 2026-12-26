package com.expense.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.expense.entity.Expense;
import com.expense.exception.ExpenseNotFound;
import com.expense.repository.ExpenseTrackerRepository;

@Service
public class ExpenseTrackerServiceImpl implements ExpenseTrackerService{

	@Autowired
	private ExpenseTrackerRepository expenseTrackerRepository;
	
	
	@Override
	public Integer saveExpense(Expense expense) {
		return expenseTrackerRepository.save(expense).getEid();
	}

	@Override
	public Expense findById(Integer eid) {
		return expenseTrackerRepository.findById(eid)
		        .orElseThrow(() -> new ExpenseNotFound("Expense not found"));
	}

	@Override
	public String deleteExpense(Integer eid) {
		expenseTrackerRepository.deleteById(eid);
		return "Deleted Successfully" ;
	}

	@Override
	public String updateExpense(Expense expense) {
		Expense exp = findById(expense.getEid());
		exp.setName(expense.getName());
		exp.setDescription(expense.getDescription());
		exp.setAmount(expense.getAmount());
		
		expenseTrackerRepository.save(exp);
		return "Updated Successfully";
	}
}
