package com.example.newsmobile.model;

public record Category(
        Long id,
        String name,
        String code,
        Integer sortOrder
) {
}
