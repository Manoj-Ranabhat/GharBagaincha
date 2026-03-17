package com.eprabidhi.Project.controller;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.CartService;
import com.eprabidhi.Project.service.OrderService;
import com.eprabidhi.Project.service.UserDetailServiceImpl;

@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private CartService cartService;

    @Autowired
    private UserDetailServiceImpl userService;

    @PostMapping("/checkout")
    public String checkout(Principal principal, Model model) {

        UserDetail user = userService.getUserByUsername(principal.getName());
        List<Cart> cartList = cartService.getByUserDetail(user);

        double totalAmount = cartList.stream()
                .mapToDouble(c -> c.getProduct().getPrice() * c.getQuantity())
                .sum();

        Order order = orderService.createOrder(user, totalAmount);

        model.addAttribute("order", order);
        model.addAttribute("amount", totalAmount * 100); // paisa
        model.addAttribute("orderId", order.getId());

        return "user/payment";
    }

}
