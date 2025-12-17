package com.example.laptopshop.domain;

import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;

import org.springframework.data.annotation.Id;
import jakarta.validation.constraints.NotBlank;

@Document(collection = "roles")
public class Role {
    @Id
    private String id;

    @NotBlank(message = "Tên Role không được để trống")
    @Indexed(unique = true)
    private String name;

    private String description;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

}
