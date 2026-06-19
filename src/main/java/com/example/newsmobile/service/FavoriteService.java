package com.example.newsmobile.service;

import com.example.newsmobile.model.FavoriteItem;
import com.example.newsmobile.repository.FavoriteRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class FavoriteService {

    private final FavoriteRepository favoriteRepository;
    private final Long demoUserId;

    public FavoriteService(FavoriteRepository favoriteRepository, @Value("${news.demo-user-id:1}") Long demoUserId) {
        this.favoriteRepository = favoriteRepository;
        this.demoUserId = demoUserId;
    }

    public List<FavoriteItem> findFavorites() {
        return favoriteRepository.findByUser(demoUserId);
    }

    public Map<String, Object> toggle(Long articleId) {
        boolean exists = favoriteRepository.exists(demoUserId, articleId);
        if (exists) {
            favoriteRepository.remove(demoUserId, articleId);
            return Map.of("favorite", false, "message", "已取消收藏");
        }
        favoriteRepository.add(demoUserId, articleId);
        return Map.of("favorite", true, "message", "收藏成功");
    }
}
