package com.eprabidhi.Project.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "orders")
public class Order {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	// User relation
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "user_id")
	private UserDetail user;

	private String status; // PENDING, PAID, FAILED

	@Column(name = "transaction_id")
	private String transactionId;

	@Column(name = "transaction_uuid")
	private String transactionUuid;

	@Column(name = "order_date")
	private LocalDateTime orderDate;

	private Double amount;
	private Double subtotal;
	private Double shipping;
	private Double tax;
	private Double total;

	@Column(name = "total_amount")
	private Double totalAmount;

	private String signature;

	// Khalti fields
	@Column(name = "payment_method")
	private String paymentMethod;

	@Column(name = "payment_token")
	private String paymentToken;

	@Column(name = "payment_status")
	private String paymentStatus;
	
	

	// Constructor
	public Order() {
	}

	@PrePersist
	public void prePersist() {
		if (orderDate == null)
			orderDate = LocalDateTime.now();
		if (transactionUuid == null || transactionUuid.isEmpty()) {
			transactionUuid = UUID.randomUUID().toString();
		}
		if (paymentStatus == null)
			paymentStatus = "PENDING";
	}

	// Getters & Setters

	public Long getId() {
		return id;
	}

	public UserDetail getUser() {
		return user;
	}

	public void setUser(UserDetail user) {
		this.user = user;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(String transactionId) {
		this.transactionId = transactionId;
	}

	public String getTransactionUuid() {
		return transactionUuid;
	}

	public void setTransactionUuid(String transactionUuid) {
		this.transactionUuid = transactionUuid;
	}

	public LocalDateTime getOrderDate() {
		return orderDate;
	}

	public Double getAmount() {
		return amount;
	}

	public void setAmount(Double amount) {
		this.amount = amount;
	}

	public Double getSubtotal() {
		return subtotal;
	}

	public void setSubtotal(Double subtotal) {
		this.subtotal = subtotal;
	}

	public Double getShipping() {
		return shipping;
	}

	public void setShipping(double shipping) {
		this.shipping = (double) shipping;
	}

	public Double getTax() {
		return tax;
	}

	public void setTax(Double tax) {
		this.tax = tax;
	}

	public Double getTotal() {
		return total;
	}

	public void setTotal(Double total) {
		this.total = total;
	}

	public Double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(Double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public String getSignature() {
		return signature;
	}

	public void setSignature(String signature) {
		this.signature = signature;
	}

	public String getPaymentMethod() {
		return paymentMethod;
	}

	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}

	public String getPaymentToken() {
		return paymentToken;
	}

	public void setPaymentToken(String paymentToken) {
		this.paymentToken = paymentToken;
	}

	public String getPaymentStatus() {
		return paymentStatus;
	}

	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}
}
