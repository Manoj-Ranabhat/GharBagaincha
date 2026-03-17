package com.eprabidhi.Project.repository;



import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.eprabidhi.Project.entity.Order;
import com.eprabidhi.Project.entity.UserDetail;

public interface OrderDao extends JpaRepository<Order, Long> {
	  Order findTopByUserOrderByOrderDateDesc(UserDetail user);
	  Order findByTransactionUuid(String transactionUuid);
	  
	  
	  
	  List<Order> findByUserOrderByOrderDateDesc(UserDetail user);
	List<Order> findByStatus(String string);

	

}
