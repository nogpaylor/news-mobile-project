package com.example.newsmobile.controller;

import com.example.newsmobile.model.NewsDetail;
import com.example.newsmobile.model.NewsListItem;
import com.example.newsmobile.service.NewsService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/news")
public class NewsController {

    private final NewsService newsService;

    public NewsController(NewsService newsService) {
        this.newsService = newsService;
    }

    @GetMapping
    public List<NewsListItem> list(
            @RequestParam(defaultValue = "all") String category,
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "20") int limit
    ) {
        return newsService.findNews(category, keyword, limit);
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> detail(@PathVariable Long id, HttpServletRequest request) {
        try {
            NewsDetail detail = newsService.findDetail(id, request);
            return ResponseEntity.ok(detail);
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.status(404).body(Map.of("message", ex.getMessage()));
        }
    }
}
