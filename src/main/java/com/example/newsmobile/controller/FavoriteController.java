package com.example.newsmobile.controller;

import com.example.newsmobile.model.FavoriteItem;
import com.example.newsmobile.service.FavoriteService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/favorites")
public class FavoriteController {

    private final FavoriteService favoriteService;

    public FavoriteController(FavoriteService favoriteService) {
        this.favoriteService = favoriteService;
    }

    @GetMapping
    public List<FavoriteItem> list() {
        return favoriteService.findFavorites();
    }

    @PostMapping("/{articleId}/toggle")
    public Map<String, Object> toggle(@PathVariable Long articleId) {
        return favoriteService.toggle(articleId);
    }
}
