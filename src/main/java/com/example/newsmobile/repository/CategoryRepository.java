package com.example.newsmobile.repository;

import com.example.newsmobile.model.Category;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class CategoryRepository {

    private final JdbcTemplate jdbcTemplate;

    public CategoryRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Category> findEnabled() {
        return jdbcTemplate.query(
                """
                SELECT id, name, code, sort_order
                FROM category
                WHERE enabled = 1
                ORDER BY sort_order ASC
                """,
                (rs, rowNum) -> new Category(
                        rs.getLong("id"),
                        rs.getString("name"),
                        rs.getString("code"),
                        rs.getInt("sort_order")
                )
        );
    }
}
