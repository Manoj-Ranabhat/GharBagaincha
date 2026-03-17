package com.eprabidhi.Project.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.repository.ProductDao;

import jakarta.transaction.Transactional;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

	 @Autowired
    private final ProductDao productDao;

   
    
    
    public ProductServiceImpl(ProductDao productDao) {
        this.productDao = productDao;
    }

    @Override
    public void saveProduct(Product product) {
        productDao.save(product);
    }

    @Override
    public List<Product> getAllProducts() {
        return productDao.findAll();
    }

    @Override
    public Product getProductById(int id) {
        return productDao.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
    }

    @Override
    public List<Product> getProductByCategory(int categoryId) {
        return productDao.findByCategoryId(categoryId);
    }

    @Override
    public Product getProductByName(String name) {
        return productDao.findByName(name);
    }

    @Override
    public List<Product> searchProductsByName(String name) {
        return productDao.findByNameContainingIgnoreCase(name);
    }

    @Override
    public List<Product> getProductsByCategoryAndSearch(Integer categoryId, String name) {
        return productDao.findByCategoryIdAndNameContainingIgnoreCase(categoryId, name);
    }
    @Override
    public List<Product> getProductByQuantity(int quantity) {
        return productDao.findByQuantity(quantity);
    }

    @Override
    public List<Product> getProductByPrice(double price) {
        return productDao.findByPriceGreaterThanEqual(price);
    }

    @Override
    public void deleteProduct(Product product) {
        productDao.delete(product);
    }

    @Override
    public void updateProduct(Product product) {
        productDao.save(product);
    }

	@Override
	public long countProducts() {
		return productDao.count();
	}

	@Override
	public void reduceStock(int id, int quantity) {
	    Product product = productDao.findById(id).orElse(null);
	    if (product != null) {
	        int newQuantity = product.getQuantity() - quantity;
	        product.setQuantity(Math.max(newQuantity, 0)); // prevent negative stock
	        productDao.save(product);
	    }
	}
	}

