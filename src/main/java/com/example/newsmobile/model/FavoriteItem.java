package com.example.newsmobile.model;

import java.time.LocalDateTime;

public record FavoriteItem(
        Long favoriteId,
        Long articleId,
        String title,
        String thumbnailUrl,
        LocalDateTime lastUpdateTime,
        LocalDateTime favoriteTime
) {
}
