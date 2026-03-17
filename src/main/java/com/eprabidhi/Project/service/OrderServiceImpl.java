package com.eprabidhi.Project.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.OrderItem;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.repository.OrderDao;
import com.eprabidhi.Project.repository.OrderItemDao;

@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderDao orderDao;
    
    

    @Autowired
    private OrderItemDao orderItemDao;

    @Autowired
    private CartService cartService;

    @Autowired
    private ProductService productService;

    @Override
    public Order createOrder(UserDetail user, Double totalAmount) {
        Order order = new Order();
        order.setUser(user);

        order.setAmount(totalAmount);
        order.setTotalAmount(totalAmount); // FIX

        order.setStatus("PENDING");
        return orderDao.save(order);
    }


    @Override
    public void markOrderPaid(Long orderId, String transactionId) {
        Order order = orderDao.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
        order.setStatus("PAID");
        order.setTransactionUuid(transactionId);
        orderDao.save(order);
    }
    
    @Override
    public Order getOrderById(Long orderId) {
        return orderDao.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
    }


    @Override
    public void saveOrderItems(Long orderId, UserDetail user) {
        Order order = getOrderById(orderId);
        List<Cart> cartList = cartService.getByUserDetail(user);

        for (Cart cart : cartList) {
            OrderItem item = new OrderItem(
                order,               // Order object
                cart.getProduct(),   // Product object
                cart.getQuantity(),  // quantity
                cart.getProduct().getPrice() // price
            );
            orderItemDao.save(item);

            productService.reduceStock(cart.getProduct().getId(), cart.getQuantity());
        }

        cartService.deleteUserCart(user);
    }

	@Override
	public Order getLatestOrderForUser(UserDetail user) {
		// TODO Auto-generated method stub
		 return orderDao.findTopByUserOrderByOrderDateDesc(user);
	}


	@Override
	public void saveOrder(Order order) {
	    orderDao.save(order);
	}
	

	@Override
	public void saveOrderItem(OrderItem orderItem) {
		orderItemDao.save(orderItem);
	}


	@Override
	public List<OrderItem> getOrderItemsByOrderId(Long orderId) {
	    return orderItemDao.findByOrderId(orderId);
	}


	@Override
	public List<Order> getOrdersByUser(UserDetail user) {
	    return orderDao.findByUserOrderByOrderDateDesc(user);
	}


	@Override
	public void saveOrderItem(Long orderId, UserDetail user) {
		// TODO Auto-generated method stub
		
	}
}
