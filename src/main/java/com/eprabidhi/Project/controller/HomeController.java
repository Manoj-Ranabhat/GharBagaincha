package com.eprabidhi.Project.controller;

import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.CategoryService;
import com.eprabidhi.Project.service.ProductService;
import com.eprabidhi.Project.service.UserDetailService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HomeController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @GetMapping({"/", "/home"})
    public String landingPage(Model model) {
        model.addAttribute("categories", categoryService.getAllCategories());
        model.addAttribute("products", productService.getAllProducts());
        return "index/index"; // public landing page
    }

    @GetMapping("/about")
    public String aboutPage() {
        return "index/about"; // public about page
    }

    @GetMapping("/contact")
    public String contactPage() {
        return "index/contact"; // public contact page
    }

    @GetMapping("/products")
    public String productsPage() {
        return "index/product"; // public products page
    }

    // User registration page
    @GetMapping("/register")
    public String registerPage() {
        return "user/register";
    }
    
}

