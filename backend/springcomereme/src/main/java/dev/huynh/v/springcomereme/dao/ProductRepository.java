package dev.huynh.v.springcomereme.dao;

import dev.huynh.v.springcomereme.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product,Long> , JpaSpecificationExecutor<Product> {


    @Query(value = "SELECT * FROM product WHERE product.id != :id ORDER BY RAND() LIMIT 4", nativeQuery = true)
    List<Product> findRandomProducts(@Param("id") Long id);


//    List<Product> findByShowHomepageTrue();
    @Query("""
        SELECT DISTINCT p
        FROM Product p
        LEFT JOIN FETCH p.productItems pi
        LEFT JOIN FETCH pi.productSize
        LEFT JOIN FETCH p.productColor
        LEFT JOIN FETCH p.brand
        LEFT JOIN FETCH p.category
        WHERE p.showHomepage = true
        """)
    List<Product> findByShowHomepageTrue();
}
