package com.example.laptopshop.repository;

import java.util.List;

import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import com.example.laptopshop.domain.User;

// crud: create read update delete
@Repository
public interface UserRepository extends MongoRepository<User, String> {
    User save(User user);

    List<User> findAll();

    void deleteById(String id);

    boolean existsByEmail(String email);

    List<User> findOneByEmail(String email);

    User findByEmail(String email);

}
