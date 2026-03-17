package com.eprabidhi.Project.controller;

import com.eprabidhi.Project.entity.Product;
import com.eprabidhi.Project.service.CategoryService;
import com.eprabidhi.Project.service.ProductService;
import com.eprabidhi.Project.service.UploadService;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ProductController {

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private UploadService uploadService;

    @Autowired
    private ProductService productService;

    // =================== ADMIN ===================

    @GetMapping("/admin/product/add")
    public String addProduct(Model model) {
        model.addAttribute("category_list", categoryService.getAllCategories());
        return "admin/add_product";
    }

    @PostMapping("/admin/product/save")
    public String saveProduct(@ModelAttribute Product product) {
        product.setAddedDate(LocalDate.now());

        if (product.getImage() != null && !product.getImage().isEmpty()) {
            product.setImageName(product.getImage().getOriginalFilename());
            uploadService.uploadProductImage(product.getImage());
        }

        productService.saveProduct(product);
        return "redirect:/admin/product/add?save=success";
    }

    @GetMapping("/admin/product/show")
    public String showProduct(Model model) {
        model.addAttribute("category_list", categoryService.getAllCategories());
        model.addAttribute("product_list", productService.getAllProducts());
        return "admin/product";
    }

    @GetMapping("/admin/product/edit/{pid}")
    public String editProduct(@PathVariable("pid") int id, Model model) {
        Product editProduct = productService.getProductById(id);
        model.addAttribute("edit_product", editProduct);
        model.addAttribute("edit", true);
        model.addAttribute("product_list", productService.getAllProducts());
        model.addAttribute("category_list", categoryService.getAllCategories());
        return "admin/edit_product";
    }

    @PostMapping("/admin/product/update")
    public String updateProduct(@ModelAttribute Product product) {
        Product oldProduct = productService.getProductById(product.getId());

        if (product.getImage() != null && !product.getImage().isEmpty()) {
            product.setImageName(product.getImage().getOriginalFilename());
            uploadService.uploadProductImage(product.getImage());
        } else {
            product.setImageName(oldProduct.getImageName());
        }

        product.setAddedDate(oldProduct.getAddedDate());

        productService.updateProduct(product);
        return "redirect:/admin/product/show";
    }

    @GetMapping("/admin/product/delete/{id}")
    public String deleteProduct(@PathVariable int id) {
        Product product = productService.getProductById(id);
        if (product != null) {
            productService.deleteProduct(product);
        }
        return "redirect:/admin/product/show?delete_success=true";
    }

    // =================== PUBLIC PRODUCTS ===================

    @GetMapping("/product")
    public String viewProductsPublic(
            @RequestParam(value = "category_id", required = false) Integer categoryId,
            @RequestParam(value = "search", required = false) String search,
            Model model) {

        List<Product> products;

        if (categoryId != null && categoryId > 0 && search != null && !search.isEmpty()) {
            products = productService.getProductsByCategoryAndSearch(categoryId, search);
        } else if (categoryId != null && categoryId > 0) {
            products = productService.getProductByCategory(categoryId);
        } else if (search != null && !search.isEmpty()) {
            products = productService.searchProductsByName(search);
        } else {
            products = productService.getAllProducts();
        }

        model.addAttribute("products", products);
        model.addAttribute("category_list", categoryService.getAllCategories());

        return "index/product"; // public page (no login)
    }

    // =================== USER PRODUCTS (after login) ===================

    @GetMapping("/user/product")
    public String viewProductsUser(
            @RequestParam(value = "category_id", required = false) Integer categoryId,
            @RequestParam(value = "search", required = false) String search,
            Model model) {

        List<Product> products;

        if (categoryId != null && categoryId > 0 && search != null && !search.isEmpty()) {
            products = productService.getProductsByCategoryAndSearch(categoryId, search);
        } else if (categoryId != null && categoryId > 0) {
            products = productService.getProductByCategory(categoryId);
        } else if (search != null && !search.isEmpty()) {
            products = productService.searchProductsByName(search);
        } else {
            products = productService.getAllProducts();
        }

        model.addAttribute("products", products);
        model.addAttribute("category_list", categoryService.getAllCategories());

        return "user/product"; // user page (requires login)
    }
    
    
 // =================== INDEX PRODUCT DETAILS ===================

    @GetMapping("/index/product/{id}")
    public String viewProductInfoPublic(@PathVariable int id, Model model) {

        Product product = productService.getProductById(id);

        if (product == null) {
            return "redirect:/product";
        }

        model.addAttribute("product", product);
        return "index/product_info"; // public product info page
    }

    
 // =================== USER PRODUCT DETAILS ===================

    @GetMapping("/user/product/{id}")
    public String viewProductInfo(@PathVariable int id, Model model) {

        Product product = productService.getProductById(id);

        if (product == null) {
            return "redirect:/user/product";
        }

        model.addAttribute("product", product);
        return "user/product_info";
    }


}
