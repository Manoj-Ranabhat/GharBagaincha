package com.eprabidhi.Project.controller;

import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.repository.OrderDao;
import com.eprabidhi.Project.service.CartService;
import com.eprabidhi.Project.util.EsewaUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/esewa")
public class EsewaController {

    @Autowired
    private OrderDao orderDao;

    @Autowired
    private CartService cartService;

    @Value("${esewa.merchantId}")
    private String merchantId;

    @Value("${esewa.secretKey}")
    private String secretKey;

    @Value("${esewa.successUrl}")
    private String successUrl;

    @Value("${esewa.failUrl}")
    private String failUrl;

    // ---------------- Checkout - generate signature ----------------
    @GetMapping("/checkout/{orderId}")
    public String checkout(@PathVariable Long orderId, Model model) throws Exception {

        Order order = orderDao.findById(orderId).orElse(null);
        if (order == null) return "redirect:/order/failed";

        String totalAmountStr = String.format("%.2f", order.getTotalAmount());
        String transactionUuid = order.getTransactionUuid();

        String signature = EsewaUtil.generateSignature(totalAmountStr, transactionUuid, merchantId, secretKey);

        model.addAttribute("totalAmount", totalAmountStr);
        model.addAttribute("transactionUuid", transactionUuid);
        model.addAttribute("merchantId", merchantId);
        model.addAttribute("signature", signature);
        model.addAttribute("successUrl", successUrl);
        model.addAttribute("failUrl", failUrl);

        return "checkout"; // JSP page
    }

    // ---------------- Success callback ----------------
    @GetMapping("/success")
    public String success(@RequestParam("transaction_uuid") String transactionUuid,
                          @RequestParam("total_amount") String totalAmount,
                          @RequestParam("product_code") String productCode,
                          @RequestParam("signature") String signature) throws Exception {

        String expectedSignature = EsewaUtil.generateSignature(totalAmount, transactionUuid, productCode, "8gBm/:&EnhH.1/q");

        if (!expectedSignature.equals(signature)) return "redirect:/order/failed";

        Order order = orderDao.findByTransactionUuid(transactionUuid);
        if (order == null) return "redirect:/order/failed";

        order.setPaymentMethod("eSewa");
        order.setPaymentToken(signature);
        order.setPaymentStatus("PAID");
        order.setStatus("PAID");

        cartService.deleteUserCart(order.getUser());
        orderDao.save(order);

        return "redirect:/order/success";
    }

    @GetMapping("/fail")
    public String fail(@RequestParam(required = false) String transaction_uuid) {
        if (transaction_uuid != null) {
            Order order = orderDao.findByTransactionUuid(transaction_uuid);
            if (order != null) {
                order.setPaymentStatus("FAILED");
                order.setStatus("FAILED");
                orderDao.save(order);
            }
        }
        return "redirect:/order/failed";
    }
}