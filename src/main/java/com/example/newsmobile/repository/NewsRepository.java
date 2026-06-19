package com.example.newsmobile.repository;

import com.example.newsmobile.model.NewsDetail;
import com.example.newsmobile.model.NewsListItem;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

@Repository
public class NewsRepository {

    private final JdbcTemplate jdbcTemplate;

    public NewsRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<NewsListItem> findNews(String categoryCode, String keyword, int limit) {
        StringBuilder sql = new StringBuilder(
                """
                SELECT id, title, summary, thumbnail_url, read_count, last_update_time,
                       category_name, category_code, source_name
                FROM v_news_list
                WHERE 1 = 1
                """
        );
        var params = new java.util.ArrayList<Object>();
        if (categoryCode != null && !categoryCode.isBlank() && !"all".equals(categoryCode)) {
            sql.append(" AND category_code = ?");
            params.add(categoryCode);
        }
        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND (LOWER(title) LIKE LOWER(?) OR LOWER(summary) LIKE LOWER(?) OR LOWER(source_name) LIKE LOWER(?))");
            String like = "%" + keyword.trim() + "%";
            params.add(like);
            params.add(like);
            params.add(like);
        }
        sql.append(" ORDER BY last_update_time DESC LIMIT ?");
        params.add(Math.max(1, Math.min(limit, 50)));

        return jdbcTemplate.query(sql.toString(), (rs, rowNum) -> new NewsListItem(
                rs.getLong("id"),
                rs.getString("title"),
                rs.getString("summary"),
                rs.getString("thumbnail_url"),
                rs.getInt("read_count"),
                rs.getTimestamp("last_update_time").toLocalDateTime(),
                rs.getString("category_name"),
                rs.getString("category_code"),
                rs.getString("source_name")
        ), params.toArray());
    }

    public Optional<NewsDetail> findDetail(Long id, Long userId) {
        List<NewsDetail> list = jdbcTemplate.query(
                """
                SELECT d.id, d.title, d.summary, d.author, d.thumbnail_url, d.content,
                       d.publish_time, d.last_update_time, d.read_count,
                       d.category_name, d.source_name,
                       CASE WHEN f.id IS NULL THEN 0 ELSE 1 END AS favorite
                FROM v_news_detail d
                LEFT JOIN favorite f ON f.article_id = d.id AND f.user_id = ?
                WHERE d.id = ?
                """,
                (rs, rowNum) -> new NewsDetail(
                        rs.getLong("id"),
                        rs.getString("title"),
                        rs.getString("summary"),
                        rs.getString("author"),
                        rs.getString("thumbnail_url"),
                        rs.getString("content"),
                        toLocalDateTime(rs.getTimestamp("publish_time")),
                        toLocalDateTime(rs.getTimestamp("last_update_time")),
                        rs.getInt("read_count"),
                        rs.getString("category_name"),
                        rs.getString("source_name"),
                        rs.getInt("favorite") == 1
                ),
                userId,
                id
        );
        return list.stream().findFirst();
    }

    public void increaseReadCount(Long articleId) {
        jdbcTemplate.update("UPDATE news_article SET read_count = read_count + 1, updated_at = CURRENT_TIMESTAMP WHERE id = ?", articleId);
    }

    public void addReadingRecord(Long articleId, Long userId, String clientIp, String userAgent) {
        jdbcTemplate.update(
                """
                INSERT INTO reading_record (user_id, article_id, client_ip, user_agent, read_time)
                VALUES (?, ?, ?, ?, CURRENT_TIMESTAMP)
                """,
                userId,
                articleId,
                clientIp,
                userAgent
        );
    }

    private java.time.LocalDateTime toLocalDateTime(Timestamp timestamp) {
        return timestamp == null ? null : timestamp.toLocalDateTime();
    }
}
