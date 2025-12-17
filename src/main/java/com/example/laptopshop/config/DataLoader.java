package com.example.laptopshop.config;

import java.io.InputStream;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import com.example.laptopshop.domain.Product;
import com.example.laptopshop.domain.Role;
import com.example.laptopshop.domain.User;
import com.example.laptopshop.repository.ProductRepository;
import com.example.laptopshop.repository.RoleRepository;
import com.example.laptopshop.repository.UserRepository;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;

@Component
public class DataLoader implements CommandLineRunner {

    private static final Logger logger = LoggerFactory.getLogger(DataLoader.class);

    private final RoleRepository roleRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final PasswordEncoder passwordEncoder;

    public DataLoader(RoleRepository roleRepository, UserRepository userRepository,
            ProductRepository productRepository, PasswordEncoder passwordEncoder) {
        this.roleRepository = roleRepository;
        this.userRepository = userRepository;
        this.productRepository = productRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) throws Exception {
        logger.info("DataLoader starting...");

        // Tạo role ADMIN nếu chưa tồn tại
        Role adminRole = roleRepository.findByName("ADMIN");
        if (adminRole == null) {
            adminRole = new Role();
            adminRole.setName("ADMIN");
            adminRole.setDescription("Administrator role");
            adminRole = roleRepository.save(adminRole);
            logger.info("Created ADMIN role");
        }

        // Tạo role USER nếu chưa tồn tại
        if (roleRepository.findByName("USER") == null) {
            Role userRole = new Role();
            userRole.setName("USER");
            userRole.setDescription("Regular user role");
            roleRepository.save(userRole);
            logger.info("Created USER role");
        }

        // Tạo tài khoản admin mặc định
        if (userRepository.findByEmail("admin@gmail.com") == null) {
            User admin = new User();
            admin.setEmail("admin@gmail.com");
            admin.setPassword(passwordEncoder.encode("123456"));
            admin.setFullName("Administrator");
            admin.setRole(adminRole);
            userRepository.save(admin);
            logger.info("Created admin user");
        }

        // Import dữ liệu products nếu chưa có
        long productCount = productRepository.count();
        logger.info("Current product count: {}", productCount);

        if (productCount == 0) {
            try {
                logger.info("Loading products from JSON...");
                ObjectMapper mapper = new ObjectMapper();
                InputStream inputStream = new ClassPathResource("products_data.json").getInputStream();
                List<Product> products = mapper.readValue(inputStream, new TypeReference<List<Product>>() {
                });
                productRepository.saveAll(products);
                logger.info("Imported {} products", products.size());
            } catch (Exception e) {
                logger.error("Error importing products: ", e);
            }
        }

        logger.info("DataLoader completed");
    }
}