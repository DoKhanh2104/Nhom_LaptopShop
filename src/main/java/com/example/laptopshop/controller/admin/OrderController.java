package com.example.laptopshop.controller.admin;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.laptopshop.domain.Order;
import com.example.laptopshop.domain.OrderDetail;
import com.example.laptopshop.service.OrderService;

@Controller
public class OrderController {
    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping("/admin/order")
    public String getDashboard(Model model) {
        List<Order> orders = this.orderService.getAllOrders();
        model.addAttribute("allOrders", orders);
        return "admin/order/show";
    }

    @GetMapping("/admin/order/view/{id}")
    public String viewOrderDetails(@PathVariable String id, Model model) {
        Order order = this.orderService.getOrderById(id);
        List<OrderDetail> orderDetails = order.getItems();
        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        return "admin/order/view";
    }

    @PostMapping("/admin/order/delete")
    public String deleteOrder(@RequestParam("orderId") String orderId, Model model) {
        this.orderService.handleDeleteOrder(orderId);
        return "redirect:/admin/order";
    }

    @GetMapping("/admin/order/update/{id}")
    public String getUpdateOrderPage(Model model, @PathVariable String id) {
        Order order = this.orderService.getOrderById(id);
        model.addAttribute("order", order);
        return "admin/order/update";
    }

    @PostMapping("/admin/order/update")
    public String postUpdateOrder(@ModelAttribute("order") Order order) {
        Order currentOrder = this.orderService.getOrderById(order.getId());
        currentOrder.setStatus(order.getStatus());
        this.orderService.handleSaveOrder(currentOrder);
        return "redirect:/admin/order";
    }

}
