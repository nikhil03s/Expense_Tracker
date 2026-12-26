package com.expense.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

import jakarta.servlet.DispatcherType;

@Configuration
public class SecurityConfig {

	@Bean
	public PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}
	
	
	
	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception
	{
		http
			.authorizeHttpRequests(auth->auth
					.dispatcherTypeMatchers(DispatcherType.FORWARD,DispatcherType.ERROR).permitAll()
					.requestMatchers("/","/Register").permitAll()
					.anyRequest().authenticated())
			.formLogin(form->form
					.loginPage("/")
					.loginProcessingUrl("/Login")
					.defaultSuccessUrl("/Welcome",true)
					.failureUrl("/?error")
					.permitAll())
			.logout(logut->logut
					.logoutUrl("/Logout")
					.logoutSuccessUrl("/?logout")
					.permitAll());
			
		return http.build();
	}
	
}
