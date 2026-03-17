package com.eprabidhi.Project.service;

import java.util.List;
import com.eprabidhi.Project.entity.Product;

public interface ProductService {

    void saveProduct(Product product);

    List<Product> getAllProducts();

    Product getProductById(int id);

    List<Product> getProductByCategory(int categoryId);

    Product getProductByName(String name);

    List<Product> getProductByQuantity(int quantity);

    List<Product> getProductByPrice(double price);

    void deleteProduct(Product product);

    void updateProduct(Product product);
    
    long countProducts();
    
    //mainly for search queryy
    List<Product> searchProductsByName(String search);

    List<Product> getProductsByCategoryAndSearch(Integer categoryId, String search);

	void reduceStock(int id, int quantity);

}
