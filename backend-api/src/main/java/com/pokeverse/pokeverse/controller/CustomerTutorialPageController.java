package com.pokeverse.pokeverse.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerTutorialPageController {

    @GetMapping("/customer/tutorial")
    public String tutorialPage(
            HttpServletRequest request,
            Model model) {

        HttpSession session = request.getSession(false);

        boolean loggedIn =
                session != null
                && session.getAttribute("customerId") instanceof Long;

        model.addAttribute("loggedIn", loggedIn);

        return "customer/tutorial";
    }
}
