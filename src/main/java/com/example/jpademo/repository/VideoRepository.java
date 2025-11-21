package com.example.jpademo.repository;

import com.example.jpademo.model.Video;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface VideoRepository extends JpaRepository<Video, Long> {
    List<Video> findByCategoryCategoryId(Long categoryId);
    List<Video> findByUserId(Long userId);
    List<Video> findByTitleContainingIgnoreCase(String q);
}
