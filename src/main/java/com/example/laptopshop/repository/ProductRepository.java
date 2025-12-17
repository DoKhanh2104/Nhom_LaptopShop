package com.example.laptopshop.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import com.example.laptopshop.domain.Product;

@Repository
public interface ProductRepository extends MongoRepository<Product, String> {

    Product save(Product product);

    List<Product> findAll();

    void deleteById(String id);

    Optional<Product> findById(String id);

}
