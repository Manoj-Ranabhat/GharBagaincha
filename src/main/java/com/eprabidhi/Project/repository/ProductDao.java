package com.eprabidhi.Project.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.eprabidhi.Project.entity.Category;
import com.eprabidhi.Project.entity.Product;

@Repository
public interface ProductDao extends JpaRepository<Product, Integer> {

	public Product findByName(String name);

	public List<Product> findByPriceBetween(double priceA, double PriceB);

	public List<Product> findByPriceLessThanEqual(double price);

	public List<Product> findByPriceGreaterThanEqual(double price);

	public List<Product> findByQuantity(int quantity);

	public List<Product> findByQuantityGreaterThanEqual(int quantity);

	public List<Product> findByQuantityLessThanEqual(int quantity);

	List<Product> findByCategoryId(int categoryId);

	List<Product> findByNameContainingIgnoreCase(String name);

	List<Product> findByCategoryIdAndNameContainingIgnoreCase(Integer categoryId, String name);

}
