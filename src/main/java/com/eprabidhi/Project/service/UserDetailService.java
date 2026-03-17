package com.eprabidhi.Project.service;

import java.util.List;

import com.eprabidhi.Project.entity.UserDetail;

public interface UserDetailService {
	
	public void saveuser(UserDetail userDetail);
	
	public List<UserDetail> getAllUsers();
	
	public UserDetail getUserById(int id);
	
	public UserDetail getUserByUsername(String username);
	
	public UserDetail getUserByEmail(String email);
	
	public void updateUser(UserDetail userDetail);
	
	public void deleteUser(UserDetail userDetail);
	
	UserDetail findByVerificationToken(String token);

	long countUsers();

}
