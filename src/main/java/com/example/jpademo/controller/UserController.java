package com.example.jpademo.controller;

import com.example.jpademo.model.User;
import com.example.jpademo.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {
    private final UserService userService;

    @GetMapping
    public List<User> list() {
        return userService.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<User> get(@PathVariable Long id) {
        return userService.findById(id).map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public User create(@RequestBody User user) {
        return userService.save(user);
    }

    @PostMapping(value = "/{id}/profile", consumes = {"multipart/form-data"})
    public ResponseEntity<User> updateProfile(@PathVariable Long id,
                                              @RequestParam(required = false) String fullname,
                                              @RequestParam(required = false) String phone,
                                              @RequestParam(required = false) MultipartFile image) throws IOException {
        User updated = userService.updateProfile(id, fullname, phone, image);
        return ResponseEntity.ok(updated);
    }
}

