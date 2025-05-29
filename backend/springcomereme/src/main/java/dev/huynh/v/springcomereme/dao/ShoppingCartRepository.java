package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.ShoppingCart;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ShoppingCartRepository extends JpaRepository<ShoppingCart,Long> {
}
