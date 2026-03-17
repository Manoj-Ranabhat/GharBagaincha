package com.eprabidhi.Project.controller;

import java.security.Principal;
import java.util.List;
import java.util.Objects;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.OrderItem;
import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.service.CartService;
import com.eprabidhi.Project.service.OrderService;
import com.eprabidhi.Project.service.ProductService;
import com.eprabidhi.Project.service.UserDetailServiceImpl;

@Controller
public class CartController {

    @Autowired
    private CartService cartService;

    @Autowired
    private ProductService productService;

    @Autowired
    private OrderService orderService;

    @Autowired
    private UserDetailServiceImpl userService;

    // ---------------- Add product to cart ----------------
    @PostMapping("/user/cart/add")
    public String addToCart(@RequestParam("productId") int productId,
                            @RequestParam("quantity") int quantity,
                            Principal principal,
                            RedirectAttributes redirectAttributes) {

        UserDetail user = userService.getUserByUsername(principal.getName());
        Product product = productService.getProductById(productId);

        if (product == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Product not found!");
            return "redirect:/user/product";
        }

        cartService.addItemToCart(user, product, quantity);
        redirectAttributes.addFlashAttribute("successMessage",
                product.getName() + " added to cart successfully!");
        return "redirect:/user/cart/view";
    }

    // ---------------- View cart ----------------
    @GetMapping("/user/cart/view")
    public String viewCart(Principal principal, Model model) {
        UserDetail user = userService.getUserByUsername(principal.getName());
        List<Cart> cartList = cartService.getByUserDetail(user);
        model.addAttribute("cartList", cartList);
        return "user/user_cart";
    }

    // ---------------- Remove item from cart ----------------
    @PostMapping("/user/cart/remove")
    public String removeFromCart(@RequestParam("cartId") int cartId,
                                 RedirectAttributes redirectAttributes) {

        boolean removed = cartService.removeItem(cartId);
        if (removed) {
            redirectAttributes.addFlashAttribute("successMessage", "Item removed from cart!");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to remove item.");
        }

        return "redirect:/user/cart/view";
    }

    // ---------------- Checkout cart and redirect to eSewa ----------------
    @PostMapping("/user/cart/checkout")
    public String checkoutCart(Principal principal, RedirectAttributes redirectAttributes) {

        UserDetail user = userService.getUserByUsername(principal.getName());
        List<Cart> cartList = cartService.getByUserDetail(user);

        if (cartList.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Your cart is empty!");
            return "redirect:/user/cart/view";
        }

        double shipping = 100.0;
        double subtotal = cartList.stream()
                .mapToDouble(item -> item.getProduct().getPrice() * item.getQuantity())
                .sum();

        double tax = subtotal * 0.13;
        double totalAmount = subtotal + tax + shipping;

        // Create Order
        Order order = new Order();
        order.setUser(user);
        order.setStatus("PENDING");
        order.setPaymentStatus("PENDING");
        order.setSubtotal(subtotal);
        order.setShipping(shipping);
        order.setTax(tax);
        order.setTotal(totalAmount);
        order.setTotalAmount(totalAmount);
        order.setTransactionUuid(java.util.UUID.randomUUID().toString());

        orderService.saveOrder(order);

        // Save Order Items
        for (Cart cart : cartList) {
            OrderItem orderItem = new OrderItem(
                    order,
                    cart.getProduct(),
                    cart.getQuantity(),
                    cart.getProduct().getPrice()
            );
            orderService.saveOrderItem(orderItem);

            productService.reduceStock(cart.getProduct().getId(), cart.getQuantity());
        }

        // Clear cart
        cartService.deleteUserCart(user);

        // Redirect to eSewa
        String esewaUrl = "https://rc.esewa.com.np/epay/main?"
                + "amt=" + String.format("%.2f", subtotal)
                + "&psc=0"
                + "&pdc=" + String.format("%.2f", shipping)
                + "&txAmt=" + String.format("%.2f", tax)
                + "&tAmt=" + String.format("%.2f", totalAmount)
                + "&scd=EPAYTEST"
                + "&pid=" + order.getTransactionUuid()
                + "&su=http://localhost:1010/user/payment/success?orderId=" + order.getId()
                + "&fu=http://localhost:1010/user/payment/failure?orderId=" + order.getId();

        return "redirect:" + esewaUrl;
    }

    // ---------------- eSewa success callback ----------------
    @GetMapping("/user/payment/success")
    public String paymentSuccess(@RequestParam("orderId") Long orderId,
                                 Model model) {

        Order order = orderService.getOrderById(orderId);

        order.setStatus("PAID");
        order.setPaymentStatus("PAID");
        orderService.saveOrder(order);

        cartService.clearCart(order.getUser());

        model.addAttribute("order", order);

        return "user/payment_success"; // Dedicated success JSP
    }

    // ---------------- eSewa failure callback ----------------
    @GetMapping("/user/payment/failure")
    public String paymentFailure(@RequestParam("orderId") Long orderId,
                                 RedirectAttributes redirectAttributes) {

        Order order = orderService.getOrderById(orderId);
        order.setPaymentStatus("FAILED");
        orderService.saveOrder(order);

        redirectAttributes.addFlashAttribute("errorMessage",
                "Payment failed or canceled.");

        return "redirect:/user/cart/view";
    }

    // ---------------- View single order ----------------
    @GetMapping("/user/order/view/{orderId}")
    public String viewOrder(@PathVariable("orderId") Long orderId,
                            Principal principal,
                            Model model,
                            RedirectAttributes redirectAttributes) {

        UserDetail user = userService.getUserByUsername(principal.getName());
        Order order = orderService.getOrderById(orderId);

        if (order == null || order.getUser() == null || !Objects.equals(order.getUser().getId(), user.getId())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Order not found!");
            return "redirect:/user/orders";
        }

        List<OrderItem> orderItems = orderService.getOrderItemsByOrderId(orderId);

        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderItems);

        return "user/order_view";
    }

    // ---------------- View all orders for user ----------------
    @GetMapping("/user/orders")
    public String viewUserOrders(Principal principal, Model model) {
        UserDetail user = userService.getUserByUsername(principal.getName());
        List<Order> orders = orderService.getOrdersByUser(user);
        model.addAttribute("orders", orders);
        return "user/user_orders";
    }
}