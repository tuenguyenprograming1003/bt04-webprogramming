package com.example.jpademo.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private String username;

    private String password;
    private String phone;
    private String fullname;
    private String email;
    @Builder.Default
    private Boolean admin = false;
    @Builder.Default
    private Boolean active = true;
    private String images; // path or filename

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    @Builder.Default
    private List<Category> categories = new ArrayList<>();
}
