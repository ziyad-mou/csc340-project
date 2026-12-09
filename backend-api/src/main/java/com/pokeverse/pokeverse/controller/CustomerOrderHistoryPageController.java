
package com.pokeverse.pokeverse.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.SessionAttribute;

import com.pokeverse.pokeverse.dto.OrderResponse;
import com.pokeverse.pokeverse.service.OrderService;

@Controller
public class CustomerOrderHistoryPageController {

    private final OrderService orderService;

    public CustomerOrderHistoryPageController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping({"/customer/orders", "/customer/history"})
    public String purchaseHistory(
            @SessionAttribute(name = "customerId", required = false)
            Long customerId,
            Model model) {

        if (customerId == null) {
            return "redirect:/customer/login";
        }

        List<OrderResponse> orders =
                orderService.getPurchaseHistory(customerId);

        model.addAttribute("orders", orders);
        model.addAttribute("loggedIn", true);

        return "customer/orders";
    }
}
