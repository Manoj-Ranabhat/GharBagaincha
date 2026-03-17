package com.eprabidhi.Project.repository;

import com.eprabidhi.Project.entity.OrderItem;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface OrderItemDao extends JpaRepository<OrderItem, Long> {
    List<OrderItem> findByOrderId(Long orderId);
}