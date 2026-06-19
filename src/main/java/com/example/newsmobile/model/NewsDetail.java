package com.example.newsmobile.model;

import java.time.LocalDateTime;

public record NewsDetail(
        Long id,
        String title,
        String summary,
        String author,
        String thumbnailUrl,
        String content,
        LocalDateTime publishTime,
        LocalDateTime lastUpdateTime,
        Integer readCount,
        String categoryName,
        String sourceName,
        boolean favorite
) {
}
