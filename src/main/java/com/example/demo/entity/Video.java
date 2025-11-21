package com.example.demo.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "videos")
public class Video {
    // ...existing code...
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;
    private String description;
    private String url;

    @ManyToOne
    @JoinColumn(name = "category_id")
    private Category category;

    // ...existing code...
    public Long getId() { return id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getUrl() { return url; }
    public void setUrl(String url) { this.url = url; }

    public Category getCategory() { return category; }
    public void setCategory(Category category) { this.category = category; }

    // ...existing code...
}

