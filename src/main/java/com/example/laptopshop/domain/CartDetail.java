package com.example.laptopshop.domain;

import org.springframework.data.mongodb.core.mapping.Field;

import jakarta.validation.constraints.Min;

public class CartDetail {
    @Field("product_id")
    private String productId;

    // Phi chuẩn hóa để hiển thị giỏ hàng nhanh
    private String productName;
    private String productImage;
    private Double productPrice;

    @Min(value = 1, message = "Số lượng tối thiểu là 1")
    private long quantity;

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductImage() {
        return productImage;
    }

    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }

    public Double getProductPrice() {
        return productPrice;
    }

    public void setProductPrice(Double productPrice) {
        this.productPrice = productPrice;
    }

    public long getQuantity() {
        return quantity;
    }

    public void setQuantity(long quantity) {
        this.quantity = quantity;
    }

}
