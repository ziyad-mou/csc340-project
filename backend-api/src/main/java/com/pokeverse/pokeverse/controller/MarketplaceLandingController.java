package com.pokeverse.pokeverse.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MarketplaceLandingController {

    // Main PokeVerse page for both roles
    @GetMapping("/")
    public String landingPage() {
        return "landing";
    }
}
