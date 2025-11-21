package com.example.demo.service;

import com.example.demo.entity.Category;
import com.example.demo.entity.User;
import com.example.demo.repository.CategoryRepository;
import com.example.demo.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class CategoryService {
    private final CategoryRepository categoryRepository;
    private final UserRepository userRepository;

    public CategoryService(CategoryRepository categoryRepository, UserRepository userRepository) {
        this.categoryRepository = categoryRepository;
        this.userRepository = userRepository;
    }

    public List<Category> findAll() {
        return categoryRepository.findAll();
    }

    public Optional<Category> findById(Long id) {
        return categoryRepository.findById(id);
    }

    @Transactional
    public Category create(Category category, Long userId) {
        if (userId != null) {
            User u = userRepository.findById(userId).orElseThrow(() -> new RuntimeException("User not found"));
            category.setUser(u);
        }
        return categoryRepository.save(category);
    }

    @Transactional
    public Category update(Long id, Category data, Long userId) {
        Category cat = categoryRepository.findById(id).orElseThrow(() -> new RuntimeException("Category not found"));
        if (data.getName() != null) cat.setName(data.getName());
        if (userId != null) {
            User u = userRepository.findById(userId).orElseThrow(() -> new RuntimeException("User not found"));
            cat.setUser(u);
        }
        return categoryRepository.save(cat);
    }

    @Transactional
    public void delete(Long id) {
        categoryRepository.deleteById(id);
    }
}

