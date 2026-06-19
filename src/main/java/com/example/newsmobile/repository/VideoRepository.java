package com.example.newsmobile.repository;

import com.example.newsmobile.model.VideoItem;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

@Repository
public class VideoRepository {

    private final JdbcTemplate jdbcTemplate;

    public VideoRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<VideoItem> findVideos() {
        return jdbcTemplate.query(
                """
                SELECT id, article_id, title, cover_url, video_url, duration_seconds,
                       source_name, publish_time, play_count
                FROM v_video_list
                ORDER BY publish_time DESC
                """,
                (rs, rowNum) -> new VideoItem(
                        rs.getLong("id"),
                        rs.getObject("article_id", Long.class),
                        rs.getString("title"),
                        rs.getString("cover_url"),
                        rs.getString("video_url"),
                        rs.getObject("duration_seconds", Integer.class),
                        rs.getString("source_name"),
                        toLocalDateTime(rs.getTimestamp("publish_time")),
                        rs.getInt("play_count")
                )
        );
    }

    private LocalDateTime toLocalDateTime(Timestamp timestamp) {
        return timestamp == null ? null : timestamp.toLocalDateTime();
    }
}
