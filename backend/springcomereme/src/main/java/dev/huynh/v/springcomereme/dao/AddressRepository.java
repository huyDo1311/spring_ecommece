package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.Address;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AddressRepository extends JpaRepository<Address,Long> {

}
