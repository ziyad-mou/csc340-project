package com.pokeverse.pokeverse.controller;

import java.util.Set;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.pokeverse.pokeverse.dto.CustomerCreateRequest;
import com.pokeverse.pokeverse.dto.CustomerUpdateRequest;
import com.pokeverse.pokeverse.entity.Customer;
import com.pokeverse.pokeverse.service.CustomerService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;

/** HTML form endpoints for US-1. Existing /api/customers endpoints remain unchanged. */
@Controller
public class CustomerProfilePageController {

    private final CustomerService customerService;
    private final Validator validator;

    public CustomerProfilePageController(CustomerService customerService, Validator validator) {
        this.customerService = customerService;
        this.validator = validator;
    }

    @GetMapping("/register")
    public String registerPage(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("customerId") instanceof Long) {
            return "redirect:/customer/search";
        }
        return "customer/register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam(defaultValue = "") String name,
            @RequestParam(defaultValue = "") String email,
            @RequestParam(defaultValue = "") String password,
            @RequestParam(defaultValue = "") String confirmPassword,
            @RequestParam(defaultValue = "") String shippingAddress,
            HttpServletRequest request,
            Model model,
            RedirectAttributes redirectAttributes) {

        name = name.trim();
        email = email.trim();
        shippingAddress = shippingAddress.trim();
        model.addAttribute("name", name);
        model.addAttribute("email", email);
        model.addAttribute("shippingAddress", shippingAddress);

        CustomerCreateRequest form = new CustomerCreateRequest(name, email, password, shippingAddress);
        Set<ConstraintViolation<CustomerCreateRequest>> violations = validator.validate(form);
        if (!violations.isEmpty() || name.length() > 100 || email.length() > 254
                || shippingAddress.length() > 255) {
            model.addAttribute("error", "Enter a valid name, email, and password (at least 8 characters).");
            return "customer/register";
        }
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match.");
            return "customer/register";
        }

        try {
            Customer customer = customerService.createCustomer(name, email, password, shippingAddress);
            HttpSession previous = request.getSession(false);
            if (previous != null) previous.invalidate();
            request.getSession(true).setAttribute("customerId", customer.getId());
            redirectAttributes.addFlashAttribute(
                "success",
                "Your customer account was created."
            );
            
            return "redirect:/customer/search";
        } catch (ResponseStatusException ex) {
            if (ex.getStatusCode().value() == HttpStatus.CONFLICT.value()) {
                model.addAttribute("error", "This email is already registered.");
                return "customer/register";
            }
            throw ex;
        }
    }

    @GetMapping("/customer/profile")
    public String profilePage(HttpServletRequest request, Model model) {
        Long customerId = sessionCustomerId(request);
        if (customerId == null) return "redirect:/customer/login";
        try {
            Customer customer = customerService.getCustomer(customerId);
            model.addAttribute("name", customer.getName());
            model.addAttribute("email", customer.getEmail());
            model.addAttribute("shippingAddress", customer.getShippingAddress() == null ? "" : customer.getShippingAddress());
            return "customer/profile";
        } catch (ResponseStatusException ex) {
            if (ex.getStatusCode().value() == HttpStatus.NOT_FOUND.value()) {
                request.getSession(false).invalidate();
                return "redirect:/customer/login";
            }
            throw ex;
        }
    }

    @PostMapping("/customer/profile")
    public String updateProfile(
            @RequestParam(defaultValue = "") String name,
            @RequestParam(defaultValue = "") String email,
            @RequestParam(defaultValue = "") String shippingAddress,
            HttpServletRequest request,
            Model model,
            RedirectAttributes redirectAttributes) {

        Long customerId = sessionCustomerId(request);
        if (customerId == null) return "redirect:/customer/login";
        name = name.trim();
        email = email.trim();
        shippingAddress = shippingAddress.trim();
        model.addAttribute("name", name);
        model.addAttribute("email", email);
        model.addAttribute("shippingAddress", shippingAddress);

        Set<ConstraintViolation<CustomerUpdateRequest>> violations = validator.validate(
                new CustomerUpdateRequest(name, email, shippingAddress));
        if (!violations.isEmpty() || name.length() > 100 || email.length() > 254
                || shippingAddress.length() > 255) {
            model.addAttribute("error", "Enter a valid name, email, and shipping address.");
            return "customer/profile";
        }
        try {
            customerService.updateCustomer(customerId, name, email, shippingAddress);
            redirectAttributes.addFlashAttribute("success", "Profile updated and saved.");
            return "redirect:/customer/profile";
        } catch (ResponseStatusException ex) {
            if (ex.getStatusCode().value() == HttpStatus.CONFLICT.value()) {
                model.addAttribute("error", "This email is already being used.");
                return "customer/profile";
            }
            throw ex;
        }
    }

    private Long sessionCustomerId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return null;
        Object id = session.getAttribute("customerId");
        return id instanceof Long ? (Long) id : null;
    }
}
