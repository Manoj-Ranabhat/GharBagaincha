package com.eprabidhi.Project.entity;

import java.io.Serializable;
import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;


@Entity
@Table(name="cart_tbl")
public class Cart implements Serializable {
	private static final long serialVersionUID = 34378L;
	
	public Cart() {
	    // Default constructor
	}

	
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="cart_id")
	
	
	private int id;
	
	
	@ManyToOne
	@JoinColumn(name="product_id")
	private Product product;
	
	private int quantity;
	
	private LocalDate addedDate;
	
	



	@Column(name="price")
	private Double price; // store price per unit (after discount)

	@ManyToOne
	@JoinColumn(name="user_id")
	private UserDetail userDetail;

	public Cart(int id, Product product , int quantity, LocalDate addedDate,double price,
			UserDetail userDetail) {
		super();
		this.id = id;
		this.product = product;
		this.quantity = quantity;
		this.addedDate = addedDate;
		this.userDetail = userDetail;
		this.price = price;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product) {
		this.product = product;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public LocalDate getAddedDate() {
		return addedDate;
	}

	public void setAddedDate(LocalDate addedDate) {
		this.addedDate = addedDate;
	}

	public UserDetail getUserDetail() {
		return userDetail;
	}

	public void setUserDetail(UserDetail userDetail) {
		this.userDetail = userDetail;
	}
	
	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	
}
