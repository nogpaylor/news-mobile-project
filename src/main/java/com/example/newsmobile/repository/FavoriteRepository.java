package com.example.newsmobile.repository;

import com.example.newsmobile.model.FavoriteItem;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class FavoriteRepository {

    private final JdbcTemplate jdbcTemplate;

    public FavoriteRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<FavoriteItem> findByUser(Long userId) {
        return jdbcTemplate.query(
                """
                SELECT favorite_id, article_id, title, thumbnail_url, last_update_time, favorite_time
                FROM v_user_favorites
                WHERE user_id = ?
                ORDER BY favorite_time DESC
                """,
                (rs, rowNum) -> new FavoriteItem(
                        rs.getLong("favorite_id"),
                        rs.getLong("article_id"),
                        rs.getString("title"),
                        rs.getString("thumbnail_url"),
                        rs.getTimestamp("last_update_time").toLocalDateTime(),
                        rs.getTimestamp("favorite_time").toLocalDateTime()
                ),
                userId
        );
    }

    public boolean exists(Long userId, Long articleId) {
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM favorite WHERE user_id = ? AND article_id = ?",
                Integer.class,
                userId,
                articleId
        );
        return count != null && count > 0;
    }

    public void add(Long userId, Long articleId) {
        if (!exists(userId, articleId)) {
            jdbcTemplate.update(
                    "INSERT INTO favorite (user_id, article_id, created_at) VALUES (?, ?, CURRENT_TIMESTAMP)",
                    userId,
                    articleId
            );
        }
    }

    public void remove(Long userId, Long articleId) {
        jdbcTemplate.update(
                "DELETE FROM favorite WHERE user_id = ? AND article_id = ?",
                userId,
                articleId
        );
    }
}
