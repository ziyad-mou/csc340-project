package com.pokeverse.pokeverse.controller;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.SessionAttribute;
import org.springframework.web.server.ResponseStatusException;

import com.pokeverse.pokeverse.dto.CustomerCreateRequest;
import com.pokeverse.pokeverse.dto.CustomerResponse;
import com.pokeverse.pokeverse.dto.CustomerUpdateRequest;
import com.pokeverse.pokeverse.entity.Customer;
import com.pokeverse.pokeverse.service.CustomerService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/customers")
public class CustomerController {

    private final CustomerService customerService;

    public CustomerController(CustomerService customerService) {
        this.customerService = customerService;
    }

    // Create Customer (public: new customers must be able to register)
    @PostMapping
    public ResponseEntity<CustomerResponse> createCustomer(
            @Valid @RequestBody CustomerCreateRequest request) {

        Customer customer = customerService.createCustomer(
                request.name(),
                request.email(),
                request.password(),
                request.shippingAddress()
        );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(CustomerResponse.from(customer));
    }

    // Get Customer by ID (logged-in customer can only view their own profile)
    @GetMapping("/{id}")
    public ResponseEntity<CustomerResponse> getCustomer(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long sessionCustomerId,
            @PathVariable Long id) {

        requireCustomer(sessionCustomerId, id);

        Customer customer = customerService.getCustomer(id);

        return ResponseEntity.ok(
                CustomerResponse.from(customer)
        );
    }

    // Update Customer (logged-in customer can only update their own profile)
    @PutMapping("/{id}")
    public ResponseEntity<CustomerResponse> updateCustomer(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long sessionCustomerId,
            @PathVariable Long id,
            @Valid @RequestBody CustomerUpdateRequest request) {

        requireCustomer(sessionCustomerId, id);

        Customer customer = customerService.updateCustomer(
                id,
                request.name(),
                request.email(),
                request.shippingAddress()
        );

        return ResponseEntity.ok(
                CustomerResponse.from(customer)
        );
    }

    // Verify authenticated customer identity.
    private void requireCustomer(
            Long sessionCustomerId,
            Long requestedCustomerId) {

        if (sessionCustomerId == null) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Please log in"
            );
        }

        if (!sessionCustomerId.equals(
                requestedCustomerId)) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "Customer ID does not match login"
            );
        }
    }
}