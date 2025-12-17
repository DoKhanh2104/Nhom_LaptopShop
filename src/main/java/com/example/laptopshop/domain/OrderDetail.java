package com.example.laptopshop.domain;

import org.springframework.data.mongodb.core.mapping.Field;

import jakarta.validation.constraints.Min;

public class OrderDetail {
    @Field("product_id")
    private String productId; // Chỉ lưu ID của Product

    // Bạn có thể lưu thêm (phi chuẩn hóa) các thông tin khác ở đây
    // để tăng tốc độ đọc, ví dụ:
    private String productName;
    private String productImage;

    @Min(value = 1, message = "Số lượng tối thiểu là 1")
    private long quantity;

    private double price;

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

    public long getQuantity() {
        return quantity;
    }

    public void setQuantity(long quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

}
