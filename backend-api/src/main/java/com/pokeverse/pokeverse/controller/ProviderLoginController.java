package com.pokeverse.pokeverse.controller;

import com.pokeverse.pokeverse.entity.Provider;
import com.pokeverse.pokeverse.service.ProviderService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/seller")
public class ProviderLoginController {

    private final ProviderService service;

    public ProviderLoginController(ProviderService service) {
        this.service = service;
    }

    @GetMapping("/login")
    public String showLogin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session != null
                && session.getAttribute("providerId") instanceof Long providerId) {
            return "redirect:/seller/profile/" + providerId;
        }

        return "provider/login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam(name = "email", defaultValue = "") String email,
            @RequestParam(name = "password", defaultValue = "") String password,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        try {
            Provider provider = service.authenticateProvider(email, password);

            HttpSession oldSession = request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);
            session.setAttribute("providerId", provider.getId());
            session.setMaxInactiveInterval(30 * 60);

            return "redirect:/seller/profile/" + provider.getId();

        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute(
                    "error", "Invalid email or password.");
            redirectAttributes.addFlashAttribute("email", email.trim());

            return "redirect:/seller/login";
        }
    }

    @PostMapping("/logout")
    public String logout(
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }

        redirectAttributes.addFlashAttribute(
                "notice", "You have logged out.");

        return "redirect:/seller/login";
    }
}