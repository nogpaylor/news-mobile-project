package com.example.newsmobile.model;

import java.time.LocalDateTime;

public record VideoItem(
        Long id,
        Long articleId,
        String title,
        String coverUrl,
        String videoUrl,
        Integer durationSeconds,
        String sourceName,
        LocalDateTime publishTime,
        Integer playCount
) {
}
