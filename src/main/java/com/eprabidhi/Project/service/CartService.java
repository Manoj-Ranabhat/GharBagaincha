package com.eprabidhi.Project.service;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.entity.UserDetail;
import java.util.List;

public interface CartService {
	
	public void SaveCart(Cart cart);
	
	public List<Cart> getByUserDetail(UserDetail userDetail);
	
	public void updateCart(Cart cart);
	
	public void deleteUserCart(UserDetail userDetail);
	
	public void deleteCart(Cart cart);
	
	public Cart getCartById(UserDetail user);

	public void addItemToCart(UserDetail user, Product product, int quantity);

	public boolean removeItem(int cartId);

	Cart getCartById(int id);

	public void clearCart(UserDetail user);


}
