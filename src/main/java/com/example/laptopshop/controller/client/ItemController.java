package com.example.laptopshop.controller.client;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import com.example.laptopshop.domain.Cart;
import com.example.laptopshop.domain.CartDetail;
import com.example.laptopshop.service.OrderService;
import com.example.laptopshop.service.ProductService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class ItemController {
    private ProductService productService;
    private OrderService orderService;

    public ItemController(ProductService productService, OrderService orderService) {
        this.productService = productService;
        this.orderService = orderService;
    }

    @GetMapping("/product/{id}")
    public String productDetail(@PathVariable("id") String id, Model model) {
        model.addAttribute("product", this.productService.handleGetProductById(id));
        return "client/product/detail";
    }

    @PostMapping("/add-product-to-cart/{id}")
    public String addProductToCart(@PathVariable("id") String id, HttpServletRequest request) {

        // Lấy session hiện tại (không tạo mới nếu không có)
        HttpSession session = request.getSession(false);

        String productId = id;
        String email = (String) session.getAttribute("email");

        this.productService.handleAddProductToCart(email, productId, session);

        return "redirect:/";
    }

    @GetMapping("/cart/show")
    public String showCartDetail(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        String email = (String) session.getAttribute("email");
        List<CartDetail> cartDetail = this.productService.handleGetCart(email);

        double totalPrice = 0;
        for (CartDetail cd : cartDetail) {
            totalPrice += cd.getProductPrice() * cd.getQuantity();
        }

        model.addAttribute("cartDetail", cartDetail);
        model.addAttribute("totalPrice", totalPrice);

        return "client/cart/show";
    }

    @PostMapping("/cart/increase/{id}")
    public String increaseQuantity(@PathVariable("id") String id, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        this.productService.increaseCartItem(email, id, session);
        return "redirect:/cart/show";
    }

    @PostMapping("/cart/decrease/{id}")
    public String decreaseQuantity(@PathVariable("id") String id, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        this.productService.decreaseCartItem(email, id, session);
        return "redirect:/cart/show";
    }

    @PostMapping("cart/remove/{id}")
    public String removeCartDetail(@PathVariable("id") String id, HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        String email = (String) session.getAttribute("email");

        this.productService.removeCartDetail(id, email, session);

        return "redirect:/cart/show";
    }

    @GetMapping("/checkout")
    public String getCheckOutPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        List<CartDetail> cartDetail = this.productService.handleGetCart(email);

        double totalPrice = 0;
        for (CartDetail cd : cartDetail) {
            totalPrice += cd.getProductPrice() * cd.getQuantity();
        }

        model.addAttribute("cartDetail", cartDetail);
        model.addAttribute("totalPrice", totalPrice);
        return "client/cart/checkout";
    }

    @PostMapping("/place-order")
    public String placeOrder(HttpServletRequest request,
            @ModelAttribute("receiverName") String receiverName,
            @ModelAttribute("receiverAddress") String receiverAddress,
            @ModelAttribute("receiverPhone") String receiverPhone) {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");

        this.orderService.handleCheckout(email, receiverName, receiverAddress, receiverPhone, session);

        return "redirect:/order-success";
    }

    @GetMapping("/order-success")
    public String orderSuccess() {
        return "client/cart/order-success";
    }
}
