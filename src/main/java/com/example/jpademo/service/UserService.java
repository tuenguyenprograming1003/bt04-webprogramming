package com.example.jpademo.service;

import com.example.jpademo.model.User;
import com.example.jpademo.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;

    private final Path uploadDir = Paths.get("uploads");

    public List<User> findAll() {
        return userRepository.findAll();
    }

    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    public User updateProfile(Long id, String fullname, String phone, MultipartFile image) throws IOException {
        User user = userRepository.findById(id).orElseThrow(() -> new RuntimeException("User not found"));
        if (fullname != null) user.setFullname(fullname);
        if (phone != null) user.setPhone(phone);
        if (image != null && !image.isEmpty()) {
            if (!Files.exists(uploadDir)) Files.createDirectories(uploadDir);
            String filename = System.currentTimeMillis() + "-" + image.getOriginalFilename();
            Path target = uploadDir.resolve(filename);
            image.transferTo(target);
            user.setImages(filename);
        }
        return userRepository.save(user);
    }
}
