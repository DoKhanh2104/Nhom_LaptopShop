package com.example.laptopshop.service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.example.laptopshop.domain.Cart;
import com.example.laptopshop.domain.CartDetail;
import com.example.laptopshop.domain.Product;
import com.example.laptopshop.domain.User;

import com.example.laptopshop.repository.CartRepository;

import com.example.laptopshop.repository.ProductRepository;

import jakarta.servlet.http.HttpSession;

@Service
public class ProductService {
    private final ProductRepository productRepository;
    private final CartRepository cartRepository;

    private final UserService userService;

    public ProductService(ProductRepository productRepository, CartRepository cartRepository,
            UserService userService) {
        this.productRepository = productRepository;
        this.cartRepository = cartRepository;
        this.userService = userService;
    }

    public List<Product> handleGetAllProduct() {
        return this.productRepository.findAll();
    }

    public Product handleSaveProduct(Product product) {
        return this.productRepository.save(product);
    }

    public Product handleGetProductById(String id) {
        return this.productRepository.findById(id).orElse(null);
    }

    public void handleDeleteProduct(String id) {
        this.productRepository.deleteById(id);
    }

    public void handleAddProductToCart(String email, String productId, HttpSession session) {
        User user = this.userService.getUserByEmail(email);

        if (user != null) {
            Cart cart = this.cartRepository.findByUserId(user.getId());

            if (cart == null) {
                cart = new Cart();
                cart.setUserId(user.getId());
                cart.setSum(0);
                cart.setItems(new ArrayList<>());
            }

            Optional<Product> productOptional = this.productRepository.findById(productId);
            if (productOptional.isPresent()) {
                Product realProduct = productOptional.get();
                List<CartDetail> items = cart.getItems();
                if (items == null) {
                    items = new ArrayList<>();
                    cart.setItems(items);
                }

                CartDetail existingDetail = items.stream()
                        .filter(item -> item.getProductId().equals(productId))
                        .findFirst().orElse(null);

                if (existingDetail != null) {
                    existingDetail.setQuantity(existingDetail.getQuantity() + 1);
                } else {
                    CartDetail newDetail = new CartDetail();
                    newDetail.setProductId(realProduct.getId());
                    newDetail.setProductName(realProduct.getName());
                    newDetail.setProductImage(realProduct.getImage());
                    newDetail.setProductPrice(realProduct.getPrice());
                    newDetail.setQuantity(1);
                    items.add(newDetail);
                }

                cart.setSum(cart.getSum() + 1);
                this.cartRepository.save(cart);
                session.setAttribute("sum", cart.getSum());
            }
        }
    }

    public List<CartDetail> handleGetCart(String email) {
        User user = this.userService.getUserByEmail(email);
        if (user != null) {
            Cart cart = this.cartRepository.findByUserId(user.getId());
            if (cart != null) {
                return cart.getItems();
            }
        }
        return new ArrayList<>();
    }

    public void increaseCartItem(String email, String productId, HttpSession session) {
        User user = this.userService.getUserByEmail(email);
        if (user == null)
            return;

        Cart cart = this.cartRepository.findByUserId(user.getId());
        if (cart == null)
            return;

        List<CartDetail> items = cart.getItems();
        if (items != null) {
            CartDetail detail = items.stream()
                    .filter(item -> item.getProductId().equals(productId))
                    .findFirst().orElse(null);

            if (detail != null) {
                detail.setQuantity(detail.getQuantity() + 1);
                cart.setSum(cart.getSum() + 1);
                this.cartRepository.save(cart);
                session.setAttribute("sum", cart.getSum());
            }
        }
    }

    public void decreaseCartItem(String email, String productId, HttpSession session) {
        User user = this.userService.getUserByEmail(email);
        if (user == null)
            return;

        Cart cart = this.cartRepository.findByUserId(user.getId());
        if (cart == null)
            return;

        List<CartDetail> items = cart.getItems();
        if (items != null) {
            CartDetail detail = items.stream()
                    .filter(item -> item.getProductId().equals(productId))
                    .findFirst().orElse(null);

            if (detail != null) {
                if (detail.getQuantity() > 1) {
                    detail.setQuantity(detail.getQuantity() - 1);
                    cart.setSum(cart.getSum() - 1);
                } else {
                    items.remove(detail);
                    cart.setSum(cart.getSum() - 1);
                }
                this.cartRepository.save(cart);
                session.setAttribute("sum", cart.getSum());
            }
        }
    }

    public void removeCartDetail(String productId, String email, HttpSession session) {
        User user = this.userService.getUserByEmail(email);
        if (user != null) {
            Cart cart = this.cartRepository.findByUserId(user.getId());
            if (cart == null)
                return;

            List<CartDetail> items = cart.getItems();
            if (items != null) {
                CartDetail cartDetail = items.stream()
                        .filter(item -> item.getProductId().equals(productId))
                        .findFirst().orElse(null);

                if (cartDetail != null) {
                    long quantity = cartDetail.getQuantity();
                    items.remove(cartDetail);

                    int newSum = cart.getSum() - (int) quantity;
                    cart.setSum(Math.max(newSum, 0));

                    this.cartRepository.save(cart);
                    session.setAttribute("sum", cart.getSum());
                }
            }
        }
    }

    public void handleUpdateCartBeforeCheckout(String email, List<CartDetail> cartDetails) {
        User user = this.userService.getUserByEmail(email);
        if (user != null) {
            Cart cart = this.cartRepository.findByUserId(user.getId());
            if (cart != null && cart.getItems() != null) {
                for (CartDetail updatedDetail : cartDetails) {
                    cart.getItems().stream()
                            .filter(item -> item.getProductId().equals(updatedDetail.getProductId()))
                            .findFirst()
                            .ifPresent(item -> item.setQuantity(updatedDetail.getQuantity()));
                }
                this.cartRepository.save(cart);
            }
        }
    }

    public long countProduct() {
        return this.productRepository.count();
    }

    public List<Product> getTopProducts(int limit) {
        List<Product> all = this.productRepository.findAll();
        all.sort((a, b) -> {
            Long sa = a.getSold() == null ? 0L : a.getSold();
            Long sb = b.getSold() == null ? 0L : b.getSold();
            return sb.compareTo(sa);
        });
        if (limit <= 0 || limit >= all.size()) {
            return all;
        }
        return new ArrayList<>(all.subList(0, limit));
    }

    public void updateProductAfterOrder(String productId, Long orderQuantity) {
        Optional<Product> productOptional = this.productRepository.findById(productId);
        if (productOptional.isPresent()) {
            Product product = productOptional.get();
            product.updateAfterOrder(orderQuantity);
            this.productRepository.save(product);
        }
    }

}
