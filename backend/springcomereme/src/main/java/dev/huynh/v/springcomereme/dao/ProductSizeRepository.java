package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.ProductSize;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ProductSizeRepository extends JpaRepository<ProductSize,Long> {

    Optional<ProductSize> findByValue(String value);
}
