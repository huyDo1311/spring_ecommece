package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.Order;
import dev.huynh.v.springcomereme.entity.ProductItem;
import org.springframework.data.jpa.repository.JpaRepository;

public interface OrderRepository extends JpaRepository<Order,Long> {

}
