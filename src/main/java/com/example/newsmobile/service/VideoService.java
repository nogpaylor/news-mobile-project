package com.example.newsmobile.service;

import com.example.newsmobile.model.VideoItem;
import com.example.newsmobile.repository.VideoRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class VideoService {

    private final VideoRepository videoRepository;

    public VideoService(VideoRepository videoRepository) {
        this.videoRepository = videoRepository;
    }

    public List<VideoItem> findVideos() {
        return videoRepository.findVideos();
    }
}
