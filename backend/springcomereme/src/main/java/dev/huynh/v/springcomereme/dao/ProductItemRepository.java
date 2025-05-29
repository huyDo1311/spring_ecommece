package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.ProductItem;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductItemRepository extends JpaRepository<ProductItem,Long> {

}
