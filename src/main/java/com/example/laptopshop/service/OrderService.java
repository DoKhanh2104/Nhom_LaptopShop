package com.example.laptopshop.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.example.laptopshop.domain.Cart;
import com.example.laptopshop.domain.CartDetail;
import com.example.laptopshop.domain.Order;
import com.example.laptopshop.domain.OrderDetail;
import com.example.laptopshop.domain.User;
import com.example.laptopshop.repository.CartRepository;
import com.example.laptopshop.repository.OrderRepository;

import jakarta.servlet.http.HttpSession;

@Service
public class OrderService {
    private final OrderRepository orderRepository;
    private final CartRepository cartRepository;
    private final UserService userService;
    private final ProductService productService;

    public OrderService(OrderRepository orderRepository, CartRepository cartRepository, UserService userService, ProductService productService) {
        this.orderRepository = orderRepository;
        this.cartRepository = cartRepository;
        this.userService = userService;
        this.productService = productService;
    }

    public void handleCheckout(String email, String receiverName, String receiverAddress, String receiverPhone,
            HttpSession session) {
        User user = this.userService.getUserByEmail(email);
        if (user == null)
            return;

        Cart cart = this.cartRepository.findByUserId(user.getId());
        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty())
            return;

        // Tạo Order mới
        Order order = new Order();
        order.setUserId(user.getId());
        order.setReceiverName(receiverName);
        order.setReceiverAddress(receiverAddress);
        order.setReceiverPhone(receiverPhone);
        order.setStatus("PENDING");

        // Chuyển CartDetail thành OrderDetail
        List<OrderDetail> orderDetails = new ArrayList<>();
        double totalPrice = 0;

        for (CartDetail cartDetail : cart.getItems()) {
            OrderDetail orderDetail = new OrderDetail();
            orderDetail.setProductId(cartDetail.getProductId());
            orderDetail.setProductName(cartDetail.getProductName());
            orderDetail.setProductImage(cartDetail.getProductImage());
            orderDetail.setPrice(cartDetail.getProductPrice());
            orderDetail.setQuantity(cartDetail.getQuantity());

            totalPrice += cartDetail.getProductPrice() * cartDetail.getQuantity();
            orderDetails.add(orderDetail);
        }

        order.setItems(orderDetails);
        order.setTotalPrice(totalPrice);

        // Lưu Order
        this.orderRepository.save(order);

        // Cập nhật quantity và sold của sản phẩm
        for (CartDetail cartDetail : cart.getItems()) {
            this.productService.updateProductAfterOrder(cartDetail.getProductId(), cartDetail.getQuantity());
        }

        // Xóa Cart
        this.cartRepository.delete(cart);
        session.setAttribute("sum", 0);
    }

    public List<Order> getOrdersByUser(String email) {
        User user = this.userService.getUserByEmail(email);
        if (user != null) {
            return this.orderRepository.findByUserId(user.getId());
        }
        return new ArrayList<>();
    }

    public List<Order> getAllOrders() {
        return this.orderRepository.findAll();
    }

    public Order getOrderById(String id) {
        return this.orderRepository.findById(id).get();
    }

    public void handleDeleteOrder(String id) {
        this.orderRepository.deleteById(id);
    }

    public void handleSaveOrder(Order order) {
        this.orderRepository.save(order);
    }

    public long countOrder() {
        return this.orderRepository.count();
    }

    public double totalPrice() {
        List<Order> orders = this.getAllOrders();
        double sum = 0;
        for (Order order : orders) {
            sum = sum + order.getTotalPrice();
        }
        return sum;
    }

}