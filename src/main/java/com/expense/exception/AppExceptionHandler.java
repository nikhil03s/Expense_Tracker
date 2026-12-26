package com.expense.exception;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class AppExceptionHandler {
	@ExceptionHandler(ExpenseNotFound.class)
	public String handleExpenseNotFound() {
	    return "redirect:/ExpenseList";
	}
}
