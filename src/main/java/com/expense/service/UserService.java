package com.expense.service;

import com.expense.entity.User;

public interface UserService {

	boolean save(User user);
	
//	boolean login(String username, String password);
	
	User findByUsername(String username);
	
	boolean emailExists(String email);
	
}
