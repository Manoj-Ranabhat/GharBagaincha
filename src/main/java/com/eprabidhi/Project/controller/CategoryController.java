package com.eprabidhi.Project.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.eprabidhi.Project.entity.Category;
import com.eprabidhi.Project.service.CategoryService;

@Controller
@RequestMapping("/admin/category")
public class CategoryController {

    @Autowired
    private CategoryService categoryService;

    // 1️⃣ Show Category Table
    @GetMapping
    public String showCategoryTable(Model model) {
        List<Category> categoryList = categoryService.getAllCategories();
        model.addAttribute("category_list", categoryList);
        return "admin/category"; // table only
    }

    // Show Add Category Form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("category_list", categories);
        return "admin/add_category"; // separate JSP for add
    }

    // 3️⃣ Handle Add Category Form Submission
    @PostMapping("/add")
    public String saveCategory(@RequestParam String name, 
                               @RequestParam String description,
                               @RequestParam("parent_cat") int parentId) {

        Category category = new Category(0, name, description, parentId, null);
        categoryService.saveCategory(category);
        return "redirect:/admin/category"; // redirect to table after adding
    }

    // 4️⃣ Show Edit Category Form
    @GetMapping("/edit/{cid}")
    public String showEditForm(@PathVariable("cid") int id, Model model) {
        Category editCat = categoryService.getCategoryById(id);
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("edit_cat", editCat);
        model.addAttribute("category_list", categories);
        return "admin/edit_category"; // separate JSP for edit
    }

    // 5️⃣ Handle Edit Category Form Submission
    @PostMapping("/update")
    public String updateCategory(@ModelAttribute Category category) {
        categoryService.updateCategory(category);
        return "redirect:/admin/category"; // redirect to table after editing
    }

    // 6️⃣ Delete Category
    @GetMapping("/delete/{id}")
    public String deleteCategory(@PathVariable int id) {
        Category category = categoryService.getCategoryById(id);
        if (category != null) {
            categoryService.deleteCategory(category);
        }
        return "redirect:/admin/category?delete_success=true";
    }
}
