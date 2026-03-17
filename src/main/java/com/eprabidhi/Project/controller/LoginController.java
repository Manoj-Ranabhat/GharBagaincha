package com.eprabidhi.Project.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class LoginController {

    // Show login page
    @GetMapping("/login")
    public String loginPage() {
        return "user/login"; // user/login.jsp
    }

    // No need to handle POST /login manually
}
