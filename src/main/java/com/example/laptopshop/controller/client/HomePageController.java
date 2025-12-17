package com.example.laptopshop.controller.client;

import java.util.List;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import com.example.laptopshop.domain.User;
import com.example.laptopshop.domain.Product;
import com.example.laptopshop.domain.dto.RegisterDTO;
import com.example.laptopshop.service.ProductService;
import com.example.laptopshop.service.UserService;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HomePageController {
    private final ProductService productService;
    private final UserService userService;
    private final PasswordEncoder passwordEncoder;

    public HomePageController(ProductService productService, UserService userService, PasswordEncoder passwordEncoder) {
        this.productService = productService;
        this.userService = userService;
        this.passwordEncoder = passwordEncoder;
    }

    @RequestMapping("/")
    public String getHomePage(@RequestParam(value = "page", defaultValue = "1") int page, Model model) {
        List<Product> allProducts = this.productService.handleGetAllProduct();
        int pageSize = 6;
        int totalPages = (int) Math.ceil((double) allProducts.size() / pageSize);
        int startIndex = (page - 1) * pageSize;
        int endIndex = Math.min(startIndex + pageSize, allProducts.size());

        List<Product> pageProducts = allProducts.subList(startIndex, endIndex);

        model.addAttribute("allProducts", pageProducts);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        return "client/homepage/show";
    }

    @GetMapping("/client/home")
    public String getProduct(@RequestParam(value = "page", defaultValue = "1") int page, Model model) {
        List<Product> allProducts = this.productService.handleGetAllProduct();
        int pageSize = 6;
        int totalPages = (int) Math.ceil((double) allProducts.size() / pageSize);
        int startIndex = (page - 1) * pageSize;
        int endIndex = Math.min(startIndex + pageSize, allProducts.size());

        List<Product> pageProducts = allProducts.subList(startIndex, endIndex);

        model.addAttribute("allProducts", pageProducts);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        return "client/homepage/show";
    }

    @GetMapping("/register")
    public String getMethodRegister(Model model) {
        model.addAttribute("registerUser", new RegisterDTO());
        return "client/auth/register";
    }

    @PostMapping("/register")
    public String postMethodRegister(Model model, @ModelAttribute("registerUser") @Valid RegisterDTO registerDTO,
            BindingResult newBindingResult) {

        if (newBindingResult.hasErrors()) {
            return "client/auth/register";
        }

        User user = this.userService.registerDTOtoUser(registerDTO);

        String hashPassword = this.passwordEncoder.encode(registerDTO.getPassword());

        user.setPassword(hashPassword);
        user.setRole(this.userService.getRoleByName("USER"));

        this.userService.handleSaveUser(user);

        return "redirect:/login";
    }

    @GetMapping("/login")
    public String getMethodLogin(Model model) {
        return "client/auth/login";
    }

    @GetMapping("/access-deny")
    public String getDeny(Model model) {
        return "client/auth/deny";
    }

}
