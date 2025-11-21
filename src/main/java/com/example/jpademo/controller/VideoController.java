package com.example.jpademo.controller;

import com.example.jpademo.model.Video;
import com.example.jpademo.repository.VideoRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/videos")
@RequiredArgsConstructor
public class VideoController {
    private final VideoRepository videoRepository;

    @GetMapping
    public List<Video> list(@RequestParam(required = false) Long categoryId) {
        if (categoryId != null) return videoRepository.findByCategoryCategoryId(categoryId);
        return videoRepository.findAll();
    }

    @GetMapping("/search")
    public List<Video> search(@RequestParam("q") String q) {
        return videoRepository.findByTitleContainingIgnoreCase(q);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Video> get(@PathVariable Long id) {
        return videoRepository.findById(id).map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Video create(@RequestBody Video video) {
        return videoRepository.save(video);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Video> update(@PathVariable Long id, @RequestBody Video payload) {
        return videoRepository.findById(id).map(v -> {
            v.setTitle(payload.getTitle());
            v.setPoster(payload.getPoster());
            v.setDescription(payload.getDescription());
            v.setActive(payload.getActive());
            v.setViews(payload.getViews());
            v.setCategory(payload.getCategory());
            v.setUser(payload.getUser());
            return ResponseEntity.ok(videoRepository.save(v));
        }).orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        if (videoRepository.existsById(id)) {
            videoRepository.deleteById(id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }
}
