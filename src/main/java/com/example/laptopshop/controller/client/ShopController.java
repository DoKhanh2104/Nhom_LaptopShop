package com.example.laptopshop.controller.client;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.laptopshop.domain.Product;
import com.example.laptopshop.service.ProductService;

@Controller
public class ShopController {
    private final ProductService productService;

    public ShopController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping("/shop")
    public String getShop(
            @RequestParam(value = "factory", required = false) String factory,
            @RequestParam(value = "target", required = false) String target,
            @RequestParam(value = "minPrice", required = false) Double minPrice,
            @RequestParam(value = "maxPrice", required = false) Double maxPrice,
            @RequestParam(value = "sort", required = false, defaultValue = "none") String sort,
            @RequestParam(value = "page", defaultValue = "1") int page,
            Model model) {

        List<Product> products = this.productService.handleGetAllProduct();

        // Filter by factory
        if (factory != null && !factory.isEmpty()) {
            products = products.stream()
                    .filter(p -> p.getFactory() != null && p.getFactory().equalsIgnoreCase(factory))
                    .collect(Collectors.toList());
        }

        // Filter by target
        if (target != null && !target.isEmpty()) {
            products = products.stream()
                    .filter(p -> p.getTarget() != null && p.getTarget().equalsIgnoreCase(target))
                    .collect(Collectors.toList());
        }

        // Filter by price
        if (minPrice != null) {
            products = products.stream()
                    .filter(p -> p.getPrice() >= minPrice)
                    .collect(Collectors.toList());
        }
        if (maxPrice != null) {
            products = products.stream()
                    .filter(p -> p.getPrice() <= maxPrice)
                    .collect(Collectors.toList());
        }

        // Sort by price
        if ("asc".equals(sort)) {
            products = products.stream()
                    .sorted((a, b) -> Double.compare(a.getPrice(), b.getPrice()))
                    .collect(Collectors.toList());
        } else if ("desc".equals(sort)) {
            products = products.stream()
                    .sorted((a, b) -> Double.compare(b.getPrice(), a.getPrice()))
                    .collect(Collectors.toList());
        }

        // Pagination
        int pageSize = 6;
        int totalPages = (int) Math.ceil((double) products.size() / pageSize);
        int startIndex = (page - 1) * pageSize;
        int endIndex = Math.min(startIndex + pageSize, products.size());

        List<Product> pageProducts = products.subList(startIndex, endIndex);

        // Get unique factories and targets for filter
        List<String> factories = this.productService.handleGetAllProduct().stream()
                .map(Product::getFactory)
                .distinct()
                .collect(Collectors.toList());
        
        List<String> targets = this.productService.handleGetAllProduct().stream()
                .map(Product::getTarget)
                .distinct()
                .collect(Collectors.toList());

        model.addAttribute("allProducts", pageProducts);
        model.addAttribute("factories", factories);
        model.addAttribute("targets", targets);
        model.addAttribute("selectedFactory", factory);
        model.addAttribute("selectedTarget", target);
        model.addAttribute("minPrice", minPrice);
        model.addAttribute("maxPrice", maxPrice);
        model.addAttribute("sort", sort);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);

        return "client/shop/show";
    }
}
