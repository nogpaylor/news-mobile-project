package com.example.newsmobile.service;

import com.example.newsmobile.model.Category;
import com.example.newsmobile.repository.CategoryRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryService {

    private final CategoryRepository categoryRepository;

    public CategoryService(CategoryRepository categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    public List<Category> findEnabled() {
        return categoryRepository.findEnabled();
    }
}
