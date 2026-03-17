package com.eprabidhi.Project.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.eprabidhi.Project.entity.UserDetail;

@Repository
public interface UserDetailDao extends JpaRepository<UserDetail, Integer> {
	UserDetail findByUsername(String username);

	UserDetail findByEmail(String email);
	
	UserDetail findByVerificationToken(String token);
}
