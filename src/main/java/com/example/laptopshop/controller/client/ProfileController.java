package com.example.laptopshop.controller.client;

import java.util.List;

import org.springframework.boot.autoconfigure.jms.JmsProperties.Listener.Session;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.example.laptopshop.domain.Order;
import com.example.laptopshop.domain.User;
import com.example.laptopshop.service.OrderService;
import com.example.laptopshop.service.UploadService;
import com.example.laptopshop.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class ProfileController {

    private final UserService userService;
    private final UploadService uploadService;
    private final OrderService orderService;

    public ProfileController(UserService userService, UploadService uploadService, OrderService orderService) {
        this.userService = userService;
        this.uploadService = uploadService;
        this.orderService = orderService;
    }

    // Trang ho so
    @GetMapping("/profile")
    public String getProfileUserPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        User user = this.userService.getUserByEmail(email);
        model.addAttribute("user", user);
        return "client/user/update";
    }

    // Cap nhat ho so
    @PostMapping("/client/profile/update")
    public String postUpdateProfileUser(@ModelAttribute("user") User user, HttpServletRequest request,
            @RequestParam("avatarFile") MultipartFile file) {
        HttpSession session = request.getSession(false);
        String id = (String) session.getAttribute("id");
        User currentUser = this.userService.handleGetUserById(id);

        if (currentUser != null) {
            currentUser.setFullName(user.getFullName());
            currentUser.setAddress(user.getAddress());
            currentUser.setPhone(user.getPhone());
            currentUser.setAvatar(user.getAvatar());

            if (file != null && !file.isEmpty()) {
                String avatar = this.uploadService.handleSaveUploadfile(file, "avatar");
                currentUser.setAvatar(avatar);
            }

            this.userService.handleSaveUser(currentUser);
            session.setAttribute("avatar", currentUser.getAvatar());
        }
        return "redirect:/";
    }

    @GetMapping("/history")
    public String getOrderHistoryPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        List<Order> orders = this.orderService.getOrdersByUser(email);
        model.addAttribute("orders", orders);
        return "client/user/orderHistory";
    }
}
