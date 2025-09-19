package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.multipart.MultipartFile;
import jakarta.servlet.ServletContext;

import com.example.demo.entity.User;
import com.example.demo.repository.UserRepository;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

@Controller
public class ProfileController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private ServletContext servletContext;

    @GetMapping("/profile")
    public String profile(Model model, Authentication auth) {
        String username = auth.getName();
        User user = userRepository.findByUsername(username).orElseThrow();
        model.addAttribute("user", user);
        return "profile";
    }

    @PostMapping("/profile")
    public String updateProfile(@ModelAttribute User user, MultipartFile image, Authentication auth) throws IOException {
        String username = auth.getName();
        User existingUser = userRepository.findByUsername(username).orElseThrow();
        
        // Update fields
        existingUser.setFullname(user.getFullname());
        existingUser.setPhone(user.getPhone());
        
        // Handle image upload
        if (image != null && !image.isEmpty()) {
            String uploadDir = servletContext.getRealPath("/uploads/");
            File uploadDirFile = new File(uploadDir);
            if (!uploadDirFile.exists()) {
                uploadDirFile.mkdirs();
            }
              
            String baseName = "img(";
            int imgNum = 1;
            while (true) {
                String fileName = baseName + imgNum + ").webp";
                Path filePath = Paths.get(uploadDir + fileName);
                if (!Files.exists(filePath)) {
                    Files.copy(image.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);
                    existingUser.setImageUrl("/uploads/" + fileName);
                    break;
                }
                imgNum++;
            }
        }
        
        userRepository.save(existingUser);
        return "redirect:/profile?success";
    }
}