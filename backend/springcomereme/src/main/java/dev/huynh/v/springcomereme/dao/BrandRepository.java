package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.Brand;
import dev.huynh.v.springcomereme.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface BrandRepository extends JpaRepository<Brand,Long> {
    Optional<Brand> findByName(String name);
}
