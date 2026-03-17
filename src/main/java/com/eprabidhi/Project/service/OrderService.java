package com.eprabidhi.Project.service;

import java.util.List;

import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.OrderItem;
import com.eprabidhi.Project.entity.UserDetail;

public interface OrderService {

    Order createOrder(UserDetail user, Double totalAmount);

    void markOrderPaid(Long orderId, String transactionId);

    void saveOrderItems(Long orderId, UserDetail user);
    
    Order getOrderById(Long orderId);

	Order getLatestOrderForUser(UserDetail user);

	void saveOrder(Order order);
	
	void saveOrderItem(OrderItem orderItem);

	List<OrderItem> getOrderItemsByOrderId(Long orderId);

	void saveOrderItem(Long orderId, UserDetail user);
	
	List<Order> getOrdersByUser(UserDetail user);

}
