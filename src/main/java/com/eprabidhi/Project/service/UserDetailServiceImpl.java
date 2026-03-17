package com.eprabidhi.Project.service;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.*;
import org.springframework.stereotype.Service;

import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.repository.UserDetailDao;

import jakarta.transaction.Transactional;

@Service
@Transactional
public class UserDetailServiceImpl implements UserDetailService, UserDetailsService {

    @Autowired
    private UserDetailDao userDetailDao;

    @Override
    public void saveuser(UserDetail userDetail) {
        userDetailDao.save(userDetail);
    }

    @Override
    public List<UserDetail> getAllUsers() {
        return userDetailDao.findAll();
    }

    @Override
    public UserDetail getUserById(int id) {
        return userDetailDao.findById(id).orElse(null);
    }

    @Override
    public UserDetail getUserByUsername(String username) {
        return userDetailDao.findByUsername(username);
    }

    @Override
    public UserDetail getUserByEmail(String email) {
        return userDetailDao.findByEmail(email);
    }

    @Override
    public void updateUser(UserDetail userDetail) {
        userDetailDao.save(userDetail);
    }

    @Override
    public void deleteUser(UserDetail userDetail) {
        userDetailDao.delete(userDetail);
    }

    @Override
    public long countUsers() {
        return userDetailDao.count();
    }

    // ================= LOGIN CONTROL =================
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        UserDetail user = userDetailDao.findByUsername(username);

        if (user == null) {
            throw new UsernameNotFoundException("User not found");
        }

        // Create Spring Security UserDetails with disabled = true if email not verified
        return User.builder()
                .username(user.getUsername())
                .password(user.getPassword())
                .disabled(!user.isEnabled()) // blocks login until email verified
                .authorities(Collections.emptyList())
                .build();
    }

    @Override
    public UserDetail findByVerificationToken(String token) {
        return userDetailDao.findByVerificationToken(token);
    }
}