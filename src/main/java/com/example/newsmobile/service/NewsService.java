package com.example.newsmobile.service;

import com.example.newsmobile.model.NewsDetail;
import com.example.newsmobile.model.NewsListItem;
import com.example.newsmobile.repository.NewsRepository;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NewsService {

    private final NewsRepository newsRepository;
    private final Long demoUserId;

    public NewsService(NewsRepository newsRepository, @Value("${news.demo-user-id:1}") Long demoUserId) {
        this.newsRepository = newsRepository;
        this.demoUserId = demoUserId;
    }

    public List<NewsListItem> findNews(String category, String keyword, int limit) {
        return newsRepository.findNews(category, keyword, limit);
    }

    public NewsDetail findDetail(Long id, HttpServletRequest request) {
        newsRepository.findDetail(id, demoUserId)
                .orElseThrow(() -> new IllegalArgumentException("新闻不存在或已下架"));
        newsRepository.increaseReadCount(id);
        newsRepository.addReadingRecord(id, demoUserId, clientIp(request), request.getHeader("User-Agent"));
        return newsRepository.findDetail(id, demoUserId)
                .orElseThrow(() -> new IllegalArgumentException("新闻不存在或已下架"));
    }

    private String clientIp(HttpServletRequest request) {
        String forwarded = request.getHeader("X-Forwarded-For");
        if (forwarded != null && !forwarded.isBlank()) {
            return forwarded.split(",")[0].trim();
        }
        return request.getRemoteAddr();
    }
}
