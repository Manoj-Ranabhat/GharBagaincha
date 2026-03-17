package com.eprabidhi.Project.controller;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.ProductService;
import com.eprabidhi.Project.service.UserDetailService;

@Controller
public class AdminController {

    @Autowired
    ProductService productService;

    @Autowired
    UserDetailService userDetailService;

    @GetMapping({ "/admin/home", "/admin/dashboard" })
    public String adminDashboard(Model model, Principal principal) {

        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }

        long totalUsers = userDetailService.countUsers();
        long totalProducts = productService.countProducts();

        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalProducts", totalProducts);

        // Add product list for Products section
        List<Product> productList = productService.getAllProducts();
        model.addAttribute("product_list", productList);

        // ✅ Add user list for Users section
        List<UserDetail> users = userDetailService.getAllUsers();
        model.addAttribute("users", users);

        return "admin/dashboard";
    }

    @PostMapping("/admin/deleteUser/{id}")
    public String deleteUser(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        // First fetch the user by ID
        UserDetail user = userDetailService.getUserById(id);
        
        if (user != null) {
            // Call your existing deleteUser method
            userDetailService.deleteUser(user);
            redirectAttributes.addFlashAttribute("message", "User deleted successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "User not found!");
        }
        
        return "redirect:/admin/dashboard";
    }

}
