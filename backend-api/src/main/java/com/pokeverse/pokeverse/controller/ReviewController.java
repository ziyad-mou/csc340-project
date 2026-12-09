
package com.pokeverse.pokeverse.controller;

import java.util.List;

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

import com.pokeverse.pokeverse.dto.CreateReviewRequest;
import com.pokeverse.pokeverse.dto.ReviewResponse;
import com.pokeverse.pokeverse.dto.UpdateReviewRequest;
import com.pokeverse.pokeverse.service.ReviewService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/reviews")
public class ReviewController {

    private final ReviewService reviewService;

    public ReviewController(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    // CREATE REVIEW
    @PostMapping
    public ResponseEntity<ReviewResponse> createReview(
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,
            @Valid @RequestBody CreateReviewRequest request) {

        requireCustomer(
                customerId,
                request.customerId()
        );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(
                        reviewService.createReview(request)
                );
    }

    // UPDATE REVIEW
    @PutMapping("/{reviewId}")
    public ReviewResponse updateReview(
            @PathVariable Long reviewId,
            @SessionAttribute(
                    name = "customerId",
                    required = false
            ) Long customerId,
            @Valid @RequestBody UpdateReviewRequest request) {

        requireCustomer(
                customerId,
                request.customerId()
        );

        return reviewService.updateReview(
                reviewId,
                request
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

    // GET SINGLE REVIEW
    @GetMapping("/{reviewId}")
    public ReviewResponse getReview(
            @PathVariable Long reviewId) {

        return reviewService.getReview(reviewId);
    }

    // GET CARD REVIEWS
    @GetMapping("/card/{cardListingId}")
    public List<ReviewResponse> getCardReviews(
            @PathVariable Long cardListingId) {

        return reviewService.getCardReviews(
                cardListingId
        );
    }

    // GET CUSTOMER REVIEWS
    @GetMapping("/customer/{customerId}")
    public List<ReviewResponse> getCustomerReviews(
            @PathVariable Long customerId) {

        return reviewService.getCustomerReviews(
                customerId
        );
    }
}
