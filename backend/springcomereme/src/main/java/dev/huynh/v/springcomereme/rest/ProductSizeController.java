package dev.huynh.v.springcomereme.rest;


import dev.huynh.v.springcomereme.entity.ProductSize;
import dev.huynh.v.springcomereme.service.ProductSizeService;
import lombok.Generated;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/size")
@RequiredArgsConstructor
public class ProductSizeController {
    private  final ProductSizeService service;

    @GetMapping("/all")
    public ResponseEntity<?> getAll(){
        return  service.getAll();
    }
    @PostMapping
    public  ResponseEntity<?> createOne(@RequestBody ProductSize size){
        return  service.createOne(size);
    }

    @DeleteMapping("/{id}")
    public  ResponseEntity<?> deleteOne(@PathVariable("id") Long id){
        return  service.deleteOne(id);
    }
}
