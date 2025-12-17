package com.example.laptopshop.repository;

import java.util.List;

import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import com.example.laptopshop.domain.Role;

@Repository
public interface RoleRepository extends MongoRepository<Role, String> {
    Role findByName(String name);

    Role findRoleById(String id);

    List<Role> findAll();

}
