package com.example.jpademo.controller;

import com.example.jpademo.model.User;
import com.example.jpademo.repository.UserRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
public class AuthController {
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public AuthController(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody User body) {
        if (body.getUsername() == null || body.getPassword() == null) return ResponseEntity.badRequest().body("username/password required");
        if (userRepository.findByUsername(body.getUsername()).isPresent()) return ResponseEntity.badRequest().body("username exists");
        body.setPassword(passwordEncoder.encode(body.getPassword()));
        body.setAdmin(false);
        User saved = userRepository.save(body);
        return ResponseEntity.ok(saved);
    }

    // Basic login is handled by http basic; we can provide an endpoint to test credentials
    @GetMapping("/whoami")
    public ResponseEntity<?> whoami(@RequestParam String username) {
        return userRepository.findByUsername(username).map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
}

