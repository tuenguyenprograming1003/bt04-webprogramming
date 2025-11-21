package com.example.demo.controller;

import com.example.demo.dto.ProfileUpdateRequest;
import com.example.demo.entity.User;
import com.example.demo.service.UserService;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

@RestController
@RequestMapping("/api/profile")
public class ProfileController {
    private final UserService userService;

    public ProfileController(UserService userService) {
        this.userService = userService;
    }

    // Update profile (fullname, phone, image)
    @PutMapping(value = "/{id}", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> updateProfile(
            @PathVariable Long id,
            @RequestPart(required = false) ProfileUpdateRequest body,
            @RequestPart(required = false) MultipartFile image
    ) throws IOException {
        String fullname = body != null ? body.getFullname() : null;
        String phone = body != null ? body.getPhone() : null;
        User updated = userService.updateProfile(id, fullname, phone, image);
        return ResponseEntity.ok(updated);
    }
}

