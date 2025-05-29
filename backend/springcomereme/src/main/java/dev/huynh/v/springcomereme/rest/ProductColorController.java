package dev.huynh.v.springcomereme.rest;

import dev.huynh.v.springcomereme.dao.ProductColorRepository;
import dev.huynh.v.springcomereme.entity.ProductColor;
import dev.huynh.v.springcomereme.entity.ProductSize;
import dev.huynh.v.springcomereme.service.ProductColorService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/color")
@RequiredArgsConstructor
public class ProductColorController {

    private  final ProductColorService service;

    @GetMapping("/all")
    public ResponseEntity<?> getAll(){

        return  service.getAll();
    }

    @PostMapping
    public  ResponseEntity<?> createOne(@RequestBody ProductColor color){
        return  service.createOne(color);
    }

    @DeleteMapping("/{id}")
    public  ResponseEntity<?> deleteOne(@PathVariable("id") Long id){
        return  service.deleteOne(id);
    }

}
