package com.example.newsmobile.model;

import java.time.LocalDateTime;

public record NewsListItem(
        Long id,
        String title,
        String summary,
        String thumbnailUrl,
        Integer readCount,
        LocalDateTime lastUpdateTime,
        String categoryName,
        String categoryCode,
        String sourceName
) {
}
