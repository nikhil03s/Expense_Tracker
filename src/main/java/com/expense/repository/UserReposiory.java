package com.expense.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.expense.entity.User;

public interface UserReposiory extends JpaRepository<User, Integer> {

	Optional<User> findByUsername(String username);

//	Optional<User> findByUsernameAndPassword(String username, String password);
	
	boolean existsByEmail(String email);

}
