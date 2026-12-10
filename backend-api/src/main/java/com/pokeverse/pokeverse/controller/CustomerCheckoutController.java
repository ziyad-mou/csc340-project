package com.pokeverse.pokeverse.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttribute;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.pokeverse.pokeverse.dto.OrderResponse;
import com.pokeverse.pokeverse.entity.CartItem;
import com.pokeverse.pokeverse.entity.Customer;
import com.pokeverse.pokeverse.service.CartService;
import com.pokeverse.pokeverse.service.CheckoutService;
import com.pokeverse.pokeverse.service.CustomerService;
import com.pokeverse.pokeverse.service.OrderService;

@Controller
@RequestMapping("/customer/checkout")
public class CustomerCheckoutController {

    private final CartService cartService;
    private final CheckoutService checkoutService;
    private final CustomerService customerService;
    private final OrderService orderService;

    public CustomerCheckoutController(
            CartService cartService,
            CheckoutService checkoutService,
            CustomerService customerService,
            OrderService orderService) {

        this.cartService = cartService;
        this.checkoutService = checkoutService;
        this.customerService = customerService;
        this.orderService = orderService;
    }

    // SHOW CHECKOUT PAGE
    @GetMapping
    public String showCheckout(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (customerId == null) {
            return "redirect:/customer/login";
        }

        List<CartItem> cartItems =
                cartService.getCartItems(customerId);

        if (cartItems.isEmpty()) {
            redirectAttributes.addFlashAttribute(
                    "error",
                    "Your cart is empty."
            );

            return "redirect:/customer/cart";
        }

        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItem item : cartItems) {

            BigDecimal itemTotal =
                    item.getCardListing().getPrice()
                            .multiply(
                                    BigDecimal.valueOf(
                                            item.getQuantity()
                                    )
                            );

            subtotal = subtotal.add(itemTotal);
        }

        Customer customer =
                customerService.getCustomer(customerId);

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("customerName", customer.getName());
        model.addAttribute("customerEmail", customer.getEmail());

        model.addAttribute(
                "shippingAddress",
                customer.getShippingAddress() == null
                        ? ""
                        : customer.getShippingAddress()
        );

        return "customer/checkout";
    }

    // PLACE THE ORDER
    @PostMapping
    public String placeOrder(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,
            @RequestParam(
                    name = "shippingAddress",
                    required = false
            ) String shippingAddress,
            RedirectAttributes redirectAttributes) {

        if (customerId == null) {
            return "redirect:/customer/login";
        }

        try {

            Customer customer =
                    customerService.getCustomer(customerId);

            // No saved address yet: use the address entered
            // on the checkout page and save it to the profile.
            if (customer.getShippingAddress() == null
                    || customer.getShippingAddress().isBlank()) {

                String newAddress =
                        shippingAddress == null
                                ? ""
                                : shippingAddress.trim();

                if (newAddress.isBlank()) {

                    redirectAttributes.addFlashAttribute(
                            "error",
                            "Please enter your shipping address."
                    );

                    return "redirect:/customer/checkout";
                }

                if (newAddress.length() > 255) {

                    redirectAttributes.addFlashAttribute(
                            "error",
                            "The shipping address must be 255 characters or fewer."
                    );

                    return "redirect:/customer/checkout";
                }

                customerService.updateCustomer(
                        customerId,
                        customer.getName(),
                        customer.getEmail(),
                        newAddress
                );
            }

            // Save order and update inventory.
            OrderResponse order =
                    checkoutService.placeCartOrder(customerId);

            // Go to a confirmation page, NOT order history.
            return "redirect:/customer/checkout/success?orderId="
                    + order.id();

        } catch (ResponseStatusException exception) {

            if (exception.getStatusCode().value()
                    == HttpStatus.NOT_FOUND.value()) {

                redirectAttributes.addFlashAttribute(
                        "error",
                        "The customer or a selected card was not found."
                );

                return "redirect:/customer/cart";
            }

            redirectAttributes.addFlashAttribute(
                    "error",
                    exception.getReason() == null
                            ? "Unable to place your order."
                            : exception.getReason()
            );

            return "redirect:/customer/checkout";

        } catch (IllegalArgumentException exception) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    exception.getMessage()
            );

            return "redirect:/customer/cart";
        }
    }

    // SHOW SUCCESS PAGE ONLY FOR AN ORDER OWNED
    // BY THE CURRENTLY LOGGED-IN CUSTOMER
    @GetMapping("/success")
    public String orderSuccess(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,
            @RequestParam(
                    name = "orderId",
                    required = false
            ) Long orderId,
            Model model) {

        if (customerId == null) {
            return "redirect:/customer/login";
        }

        if (orderId == null) {
            return "redirect:/customer/cart";
        }

        OrderResponse order =
                orderService.getPurchaseHistory(customerId)
                        .stream()
                        .filter(savedOrder ->
                                savedOrder.id().equals(orderId))
                        .findFirst()
                        .orElseThrow(() ->
                                new ResponseStatusException(
                                        HttpStatus.NOT_FOUND,
                                        "Order not found."
                                )
                        );

        model.addAttribute("order", order);

        return "customer/order-success";
    }
}