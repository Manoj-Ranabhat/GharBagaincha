package com.eprabidhi.Project.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.repository.OrderDao;

@Controller
@RequestMapping("/admin")
public class AdminOrderController {

    @Autowired
    private OrderDao orderDao;

    @GetMapping("/orders")
    public String showOrders(Model model) {

        List<Order> orders = orderDao.findAll();

        model.addAttribute("orders", orders);

        return "admin/admin_orders"; // JSP name
    }
}
