package com.eprabidhi.Project.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.UserDetail;

public interface CartDao extends JpaRepository<Cart, Integer> {
    
    // Fetch all cart items by user
   public List<Cart> findByUserDetail(UserDetail userDetail);
    
    // Delete all cart items for a user
   public  void deleteByUserDetail(UserDetail userDetail);
}
