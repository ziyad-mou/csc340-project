
package com.pokeverse.pokeverse.controller;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttribute;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.pokeverse.pokeverse.dto.CreateReviewRequest;
import com.pokeverse.pokeverse.entity.CardListing;
import com.pokeverse.pokeverse.repository.CardListingRepository;
import com.pokeverse.pokeverse.repository.ReviewRepository;
import com.pokeverse.pokeverse.service.ReviewService;

@Controller
public class CustomerReviewPageController {

    private final ReviewService reviewService;
    private final ReviewRepository reviewRepository;
    private final CardListingRepository cardListingRepository;

    public CustomerReviewPageController(
            ReviewService reviewService,
            ReviewRepository reviewRepository,
            CardListingRepository cardListingRepository) {

        this.reviewService = reviewService;
        this.reviewRepository = reviewRepository;
        this.cardListingRepository = cardListingRepository;
    }

    // SHOW REVIEWS PAGE
    @GetMapping("/customer/reviews/card/{cardListingId}")
    public String cardReviews(
            @PathVariable Long cardListingId,

            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,

            Model model) {

        CardListing card = cardListingRepository
                .findById(cardListingId)
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Card listing not found"
                        )
                );

        model.addAttribute("card", card);

        model.addAttribute(
                "reviews",
                reviewService.getCardReviews(cardListingId)
        );

        model.addAttribute(
                "loggedIn",
                customerId != null
        );

        model.addAttribute(
                "alreadyReviewed",
                customerId != null
                    && reviewRepository
                        .existsByCustomerIdAndCardListingId(
                                customerId,
                                cardListingId
                        )
        );

        model.addAttribute(
                "canReview",
                customerId != null
                    && reviewService.canReview(
                            customerId,
                            cardListingId
                    )
        );

        return "customer/reviews";
    }

    // SUBMIT CUSTOMER REVIEW
    @PostMapping("/customer/reviews/card/{cardListingId}")
    public String writeReview(
            @PathVariable Long cardListingId,

            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,

            @RequestParam(required = false)
            Integer rating,

            @RequestParam(defaultValue = "")
            String comment,

            RedirectAttributes redirectAttributes) {

        if (customerId == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Please log in to write a review."
            );

            return "redirect:/customer/login";
        }

        try {

            reviewService.createReview(
                    new CreateReviewRequest(
                            customerId,
                            cardListingId,
                            rating,
                            comment
                    )
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Your review was posted."
            );

        } catch (ResponseStatusException exception) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    exception.getReason() != null
                        ? exception.getReason()
                        : "Unable to save review."
            );
        }

        return "redirect:/customer/reviews/card/"
                + cardListingId;
    }
}
