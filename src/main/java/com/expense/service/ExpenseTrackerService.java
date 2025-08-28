package com.expense.service;

import com.expense.entity.Expense;

public interface ExpenseTrackerService {

	Integer saveExpense(Expense expense);
	
	Expense findById(Integer eid);

	String deleteExpense(Integer eid);

	String updateExpense(Expense expense);

}
