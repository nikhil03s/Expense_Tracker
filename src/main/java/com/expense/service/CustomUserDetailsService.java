package com.expense.service;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.expense.entity.User;
import com.expense.repository.UserReposiory;

@Service
public class CustomUserDetailsService implements UserDetailsService  {
	
	
	private final UserReposiory userReposiory;
	
	public CustomUserDetailsService(UserReposiory userReposiory)
	{
		this.userReposiory=userReposiory;
	}
	
	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		// TODO Auto-generated method stub
		User user =userReposiory.findByUsername(username)
				.orElseThrow(()->new UsernameNotFoundException("User not Found"));
		
		return org.springframework.security.core.userdetails.User
				.withUsername(user.getUsername())
				.password(user.getPassword())
				.roles("USER")
				.build();
	}

}
