package com.example.laptopshop.domain;

import java.util.List;

import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import org.springframework.data.mongodb.core.mapping.Field;

import org.springframework.data.annotation.Id;
import jakarta.validation.constraints.Min;

@Document(collection = "carts")
public class Cart {
    @Id
    private String id;

    @Min(value = 0)
    private int sum; // Tên không rõ ràng, có thể là totalItems

    // Mỗi giỏ hàng thuộc về 1 User
    @Field("user_id")
    @Indexed(unique = true) // Mỗi user chỉ có 1 giỏ hàng
    private String userId;

    // GỘP (EMBEDDING): Danh sách CartDetail giờ nằm ở đây
    private List<CartDetail> items;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public int getSum() {
        return sum;
    }

    public void setSum(int sum) {
        this.sum = sum;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public List<CartDetail> getItems() {
        return items;
    }

    public void setItems(List<CartDetail> items) {
        this.items = items;
    }

}
