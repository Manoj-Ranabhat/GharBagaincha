package com.eprabidhi.Project.controller;

import java.util.List;
import java.util.UUID;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.CartService;
import com.eprabidhi.Project.service.OrderService;
import com.eprabidhi.Project.service.UserDetailService;
import com.eprabidhi.Project.util.EsewaUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class CheckoutController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private CartService cartService;

    @Autowired
    private UserDetailService userDetailService;

    // -------------------- Start Checkout --------------------
    @PostMapping("/startcheckout")
    public String checkout(Model model,
                           @ModelAttribute("orderId") Long orderId) throws Exception {

        // Fetch the order
        Order order = orderService.getOrderById(orderId);
        if(order == null) {
            return "redirect:/user/cart/view"; // fallback if order not found
        }

        // Get user and cart items
        UserDetail user = order.getUser();
        List<Cart> cartList = cartService.getByUserDetail(user);

        if(cartList.isEmpty()) {
            return "redirect:/user/cart/view"; // cart is empty
        }

        // -------------------- Calculate amounts --------------------
        double subtotal = cartList.stream()
                                  .mapToDouble(item -> item.getProduct().getPrice() * item.getQuantity())
                                  .sum();

        double shipping = 50;           // shipping fee
        double tax = subtotal * 0.13;   // 13% tax
        double psc = 0;                 // service charge (sandbox)
        double pdc = 0;                 // delivery charge (sandbox)
        double tAmt = subtotal + shipping + tax + psc + pdc; // total amount to send

        // Update order with amounts
        order.setSubtotal(subtotal);
        order.setShipping(shipping);
        order.setTax(tax);
        order.setTotal(tAmt);
        order.setTotalAmount(tAmt);

        // Generate transaction UUID if not already set
        if(order.getTransactionUuid() == null || order.getTransactionUuid().isEmpty()) {
            order.setTransactionUuid(UUID.randomUUID().toString());
        }

        orderService.saveOrder(order);

        // -------------------- Prepare eSewa payment --------------------
        String productCode = "EPAYTEST";   // sandbox product code
        String secretKey = "8gBm/:&EnhH.1/q"; // sandbox secret key
        String totalAmountStr = String.format("%.2f", tAmt);
        String transactionUuid = order.getTransactionUuid();

        String signature = EsewaUtil.generateSignature(totalAmountStr, transactionUuid, productCode, secretKey);

        // Add attributes to JSP for eSewa form
        model.addAttribute("totalAmount", totalAmountStr);
        model.addAttribute("transactionUuid", transactionUuid);
        model.addAttribute("productCode", productCode);
        model.addAttribute("signature", signature);
        model.addAttribute("successUrl", "http://localhost:1010/esewa/success");
        model.addAttribute("failUrl", "http://localhost:1010/esewa/fail");

        return "payment"; // JSP page containing eSewa form
    }
}