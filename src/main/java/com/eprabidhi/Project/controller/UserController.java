package com.eprabidhi.Project.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.*;

@Controller
@RequestMapping("/user")
public class UserController {

	
	  @Autowired
	    private ProductService productService;

	    @Autowired
	    private CategoryService categoryService;

	  

    @Autowired
    private UserDetailService userDetailService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private EmailService emailService;
    

    // ================= USER HOME =================
    @GetMapping("/home")
    public String landingPage(Model model) {
        model.addAttribute("categories", categoryService.getAllCategories());
        model.addAttribute("products", productService.getAllProducts());
        return "user/index"; // User home page
    }

    // ================= ABOUT PAGE =================
    @GetMapping("/about")
    public String aboutPage() {
        return "user/about";
    }

    // ================= CONTACT PAGE =================
    @GetMapping("/contact")
    public String contactPage() {
        return "user/contact";
    }

//    // ================= PRODUCTS PAGE =================
//    @GetMapping("/products")
//    public String productsPage(Model model,
//                               @RequestParam(value = "category_id", required = false) Integer categoryId,
//                               @RequestParam(value = "search", required = false) String search) {
//
//        // Fetch products based on category or search
//        if (categoryId != null && categoryId > 0 && search != null && !search.isEmpty()) {
//            model.addAttribute("products", productService.getProductsByCategoryAndSearch(categoryId, search));
//        } else if (categoryId != null && categoryId > 0) {
//            model.addAttribute("products", productService.getProductByCategory(categoryId));
//        } else if (search != null && !search.isEmpty()) {
//            model.addAttribute("products", productService.searchProductsByName(search));
//        } else {
//            model.addAttribute("products", productService.getAllProducts());
//        }
//
//        model.addAttribute("categories", categoryService.getAllCategories());
//        return "user/product";
//    }

 
  
    // ================= VIEW PROFILE =================
    @GetMapping("/profile")
    public String viewProfile(Model model, java.security.Principal principal) {
        String username = principal.getName();
        UserDetail user = userDetailService.getUserByUsername(username);
        model.addAttribute("user", user);
        return "user/profile";
    }

    // ================= UPDATE PROFILE =================
    @PostMapping("/profile")
    public String updateProfile(@ModelAttribute("user") UserDetail updatedUser,
                                java.security.Principal principal,
                                RedirectAttributes redirectAttrs) {
        String username = principal.getName();
        UserDetail existingUser = userDetailService.getUserByUsername(username);

        if (existingUser != null) {
            existingUser.setFirstName(updatedUser.getFirstName());
            existingUser.setLastName(updatedUser.getLastName());
            existingUser.setEmail(updatedUser.getEmail());
            existingUser.setPhone(updatedUser.getPhone());
            existingUser.setAddress(updatedUser.getAddress());

            userDetailService.updateUser(existingUser);
            redirectAttrs.addFlashAttribute("message", "Profile updated successfully!");
        } else {
            redirectAttrs.addFlashAttribute("message", "User not found!");
        }

        return "redirect:/user/profile";
    }

    // ================= CHANGE PASSWORD =================
    @PostMapping("/changePassword")
    public String changePassword(@RequestParam("currentPassword") String currentPassword,
                                 @RequestParam("newPassword") String newPassword,
                                 @RequestParam("confirmPassword") String confirmPassword,
                                 java.security.Principal principal,
                                 RedirectAttributes redirectAttrs) {

        String username = principal.getName();
        UserDetail user = userDetailService.getUserByUsername(username);

        if (user == null) {
            redirectAttrs.addFlashAttribute("passwordMessage", "User not found!");
            return "redirect:/user/profile";
        }

        // Verify current password
        if (!passwordEncoder.matches(currentPassword, user.getPassword())) {
            redirectAttrs.addFlashAttribute("passwordMessage", "Current password is incorrect!");
            return "redirect:/user/profile";
        }

        // Check new password confirmation
        if (!newPassword.equals(confirmPassword)) {
            redirectAttrs.addFlashAttribute("passwordMessage", "New passwords do not match!");
            return "redirect:/user/profile";
        }

        // Update password
        user.setPassword(passwordEncoder.encode(newPassword));
        userDetailService.updateUser(user);
        redirectAttrs.addFlashAttribute("passwordMessage", "Password changed successfully!");

        return "redirect:/user/profile";
    }


    

    // ===== REGISTER GET =====
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new UserDetail());
        return "user/register";
    }

    // ===== REGISTER POST =====
    @PostMapping("/register")
    public String processRegister(@ModelAttribute("user") UserDetail user,
                                  @RequestParam("cpassword") String cpassword,
                                  RedirectAttributes redirectAttrs) {

        // 1. Password match check
        if (!user.getPassword().equals(cpassword)) {
            redirectAttrs.addFlashAttribute("message", "Passwords do not match");
            redirectAttrs.addFlashAttribute("messageType", "error");
            return "redirect:/user/register";
        }

        // 2. Encode password & disable user until verified
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setEnabled(false);
        user.setActive("Y");
        user.setVerificationToken(java.util.UUID.randomUUID().toString());

        try {
            userDetailService.saveuser(user);

            // 3. Send verification email
            emailService.sendVerificationEmail(user.getEmail(), user.getVerificationToken());

        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("message", "Email or username already exists");
            redirectAttrs.addFlashAttribute("messageType", "error");
            return "redirect:/user/register";
        }

        // ✅ SUCCESS MESSAGE
        redirectAttrs.addFlashAttribute("message", "Registered successfully! Check your email to verify.");
        redirectAttrs.addFlashAttribute("messageType", "success");
        return "redirect:/user/register";
    }
    // ===== EMAIL VERIFICATION =====
    @GetMapping("/verify")
    public String verifyUser(@RequestParam("token") String token) {
        UserDetail user = userDetailService.findByVerificationToken(token);
        if (user != null) {
            user.setEnabled(true);
            user.setVerificationToken(null);
            userDetailService.updateUser(user);
            return "redirect:/user/login?verified=true";
        } else {
            return "redirect:/user/login?verified=false";
        }
    }

    // ===== LOGIN GET =====
    @GetMapping("/login")
    public String showLoginPage(@RequestParam(value = "error", required = false) String error,
                                @RequestParam(value = "logout", required = false) String logout,
                                @RequestParam(value = "verified", required = false) String verified,
                                Model model) {

        if (error != null) {
            model.addAttribute("message", "Invalid username or password!");
            model.addAttribute("messageType", "error");
        } else if ("true".equals(verified)) {
            model.addAttribute("message", "Email verified successfully. Please login.");
            model.addAttribute("messageType", "success");
        } else if ("false".equals(verified)) {
            model.addAttribute("message", "Invalid or expired verification link.");
            model.addAttribute("messageType", "error");
        } else if (logout != null) {
            model.addAttribute("message", "Logged out successfully.");
            model.addAttribute("messageType", "success");
        }

        return "user/login"; 
    }
    }




















