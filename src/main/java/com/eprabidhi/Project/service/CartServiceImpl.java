package com.eprabidhi.Project.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.eprabidhi.Project.entity.Cart;
import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.entity.UserDetail;
import com.eprabidhi.Project.repository.CartDao;

import jakarta.transaction.Transactional;

@Service
@Transactional
public class CartServiceImpl implements CartService {

    @Autowired
    private CartDao cartDao;

    @Override
    public void SaveCart(Cart cart) {
        cartDao.save(cart);
    }

    @Override
    public List<Cart> getByUserDetail(UserDetail userDetail) {
        return cartDao.findByUserDetail(userDetail);
    }

    @Override
    public void updateCart(Cart cart) {
        cartDao.save(cart);
    }

    @Override
    public void deleteUserCart(UserDetail userDetail) {
        cartDao.deleteByUserDetail(userDetail);
    }

    @Override
    public void deleteCart(Cart cart) {
        cartDao.delete(cart);
    }

    @Override
    public Cart getCartById(int id) {
        return cartDao.findById(id).orElse(null);
    }

    @Override
    public void addItemToCart(UserDetail user, Product product, int quantity) {
        // Check if the product is already in the user's cart
        List<Cart> userCart = cartDao.findByUserDetail(user);
        for (Cart c : userCart) {
            if (c.getProduct().getId() == product.getId()) {
                // If product exists, just update quantity
                c.setQuantity(c.getQuantity() + quantity);
                cartDao.save(c);
                return;
            }
        }

        // If product is not in cart, create new cart item
        Cart cart = new Cart();
        cart.setUserDetail(user);
        cart.setProduct(product);
        cart.setQuantity(quantity);
        cart.setAddedDate(LocalDate.now());

        cartDao.save(cart);
    }

    @Override
    public boolean removeItem(int cartId) {
        try {
            cartDao.deleteById(cartId); // delete cart by ID
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public Cart getCartById(UserDetail user) {
        List<Cart> carts = cartDao.findByUserDetail(user);
        if (carts != null && !carts.isEmpty()) {
            return carts.get(0);
        }
        return null;
    }

    @Override
    public void clearCart(UserDetail user) {
        cartDao.deleteByUserDetail(user);
    }
}
