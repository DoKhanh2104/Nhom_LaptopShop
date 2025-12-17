package com.example.laptopshop.controller;

import java.io.InputStream;
import java.util.List;

import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;

import com.example.laptopshop.domain.Product;
import com.example.laptopshop.domain.Role;
import com.example.laptopshop.domain.User;
import com.example.laptopshop.repository.CartRepository;
import com.example.laptopshop.repository.ProductRepository;
import com.example.laptopshop.repository.RoleRepository;
import com.example.laptopshop.repository.UserRepository;
import com.example.laptopshop.service.UserService;

@Controller
public class AdminController {

    private final UserService userService;
    private final PasswordEncoder passwordEncoder;
    private final ProductRepository productRepository;
    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final CartRepository cartRepository;

    public AdminController(UserService userService, PasswordEncoder passwordEncoder,
            ProductRepository productRepository, UserRepository userRepository,
            RoleRepository roleRepository, CartRepository cartRepository) {
        this.userService = userService;
        this.passwordEncoder = passwordEncoder;
        this.productRepository = productRepository;
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.cartRepository = cartRepository;
    }

    @GetMapping("/create-admin")
    @ResponseBody
    public String createAdmin() {
        // Kiểm tra xem admin đã tồn tại chưa
        if (userService.getUserByEmail("admin@gmail.com") != null) {
            return "Admin already exists!";
        }

        // Tạo admin
        User admin = new User();
        admin.setEmail("admin@gmail.com");
        admin.setPassword(passwordEncoder.encode("123456"));
        admin.setFullName("Administrator");

        Role adminRole = userService.getRoleByName("ADMIN");
        admin.setRole(adminRole);

        userService.handleSaveUser(admin);

        return "Admin created successfully! Email: admin@gmail.com, Password: 123456";
    }

    @GetMapping("/check-data")
    @ResponseBody
    public String checkData() {
        return "Products: " + productRepository.count() +
                ", Users: " + userRepository.count() +
                ", Roles: " + roleRepository.count();
    }

    @GetMapping("/import-products")
    @ResponseBody
    public String importProducts() {
        try {
            ObjectMapper mapper = new ObjectMapper();
            InputStream inputStream = new ClassPathResource("products_data.json").getInputStream();
            List<Product> products = mapper.readValue(inputStream, new TypeReference<List<Product>>() {
            });
            productRepository.saveAll(products);
            return "Imported " + products.size() + " products successfully!";
        } catch (Exception e) {
            return "Error importing products: " + e.getMessage();
        }
    }

    @GetMapping("/clear-carts")
    @ResponseBody
    public String clearCarts() {
        cartRepository.deleteAll();
        return "All carts cleared!";
    }
}