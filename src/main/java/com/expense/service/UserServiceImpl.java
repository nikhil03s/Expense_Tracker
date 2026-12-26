package com.expense.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.expense.entity.User;
import com.expense.exception.UserNotFound;
import com.expense.repository.UserReposiory;

@Service
public class UserServiceImpl implements UserService{

	@Autowired
	private UserReposiory userReposiory;
	
	@Override
	public boolean save(User user) {
		Optional<User> opt = userReposiory.findByUsername(user.getUsername());
		if (opt.isPresent()) {
			return false;
		}
		userReposiory.save(user);
		return true;
	}

	@Override
	public boolean login(String username, String password) {
	    return userReposiory.findByUsernameAndPassword(username, password).isPresent();
	}


	@Override
	public User findByUsername(String username) {
		return userReposiory.findByUsername(username).orElseThrow(() -> new UserNotFound("User Not Registered"));

	}
	@Override
	public boolean emailExists(String email) {
	    return userReposiory.existsByEmail(email);
	}

}
