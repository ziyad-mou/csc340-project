package com.pokeverse.pokeverse.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.SessionAttribute;
import org.springframework.web.server.ResponseStatusException;

import com.pokeverse.pokeverse.dto.OrderResponse;
import com.pokeverse.pokeverse.dto.PlaceOrderRequest;
import com.pokeverse.pokeverse.service.OrderService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    // =========================================
    // CREATE AN ORDER
    // =========================================

    @PostMapping
    public ResponseEntity<OrderResponse> placeOrder(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long sessionCustomerId,
            @Valid @RequestBody PlaceOrderRequest request) {

        // Customers can only place orders for themselves.
        requireCustomer(sessionCustomerId, request.customerId());

        List<OrderService.OrderLine> items =
                request.items()
                        .stream()
                        .map(item -> new OrderService.OrderLine(
                                item.cardListingId(),
                                item.quantity()
                        ))
                        .toList();

        OrderResponse response = orderService.placeOrder(
                request.customerId(),
                items
        );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(response);
    }

    // =========================================
    // GET CUSTOMER PURCHASE HISTORY
    // =========================================

    @GetMapping("/customer/{customerId}")
    public List<OrderResponse> getPurchaseHistory(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long sessionCustomerId,
            @PathVariable Long customerId) {

        // Customers can only view their own purchase history.
        requireCustomer(sessionCustomerId, customerId);

        return orderService.getPurchaseHistory(customerId);
    }

    // =========================================
    // GET ONE ORDER
    // =========================================

    @GetMapping("/{orderId}")
    public OrderResponse getOrder(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long sessionCustomerId,
            @PathVariable Long orderId) {

        // Check login before looking up the order.
        requireLogin(sessionCustomerId);

        OrderResponse order = orderService.getOrder(orderId);

        // Customers can only view their own orders.
        requireCustomer(sessionCustomerId, order.customerId());

        return order;
    }

    // =========================================
    // VERIFY AUTHENTICATED CUSTOMER IDENTITY
    // =========================================

    private void requireLogin(Long sessionCustomerId) {

        if (sessionCustomerId == null) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Please log in"
            );
        }
    }

    private void requireCustomer(
            Long sessionCustomerId,
            Long requestedCustomerId) {

        requireLogin(sessionCustomerId);

        if (!sessionCustomerId.equals(
                requestedCustomerId)) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "Customer ID does not match login"
            );
        }
    }
}