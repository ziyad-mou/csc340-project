package com.pokeverse.pokeverse.service;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import com.pokeverse.pokeverse.dto.OrderResponse;
import com.pokeverse.pokeverse.entity.CartItem;

@Service
public class CheckoutService {

    private final CartService cartService;
    private final OrderService orderService;

    public CheckoutService(
            CartService cartService,
            OrderService orderService) {

        this.cartService = cartService;
        this.orderService = orderService;
    }

    @Transactional
    public OrderResponse placeCartOrder(Long customerId) {

        // Get the logged-in customer's cart.
        List<CartItem> cartItems =
                cartService.getCartItems(customerId);

        if (cartItems.isEmpty()) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Your cart is empty."
            );
        }

        // Convert cart items into order items.
        List<OrderService.OrderLine> orderLines =
                cartItems.stream()
                        .map(item -> new OrderService.OrderLine(
                                item.getCardListing().getId(),
                                item.getQuantity()
                        ))
                        .toList();

        // Save the order and update inventory.
        OrderResponse order = orderService.placeOrder(
                customerId,
                orderLines
        );

        // Clear purchased items from the cart.
        for (CartItem item : cartItems) {
            cartService.removeItem(
                    customerId,
                    item.getId()
            );
        }

        return order;
    }
}
