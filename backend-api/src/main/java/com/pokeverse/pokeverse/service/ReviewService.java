
package com.pokeverse.pokeverse.service;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import com.pokeverse.pokeverse.dto.CreateReviewRequest;
import com.pokeverse.pokeverse.dto.ReviewResponse;
import com.pokeverse.pokeverse.dto.UpdateReviewRequest;
import com.pokeverse.pokeverse.entity.CardListing;
import com.pokeverse.pokeverse.entity.Customer;
import com.pokeverse.pokeverse.entity.Review;
import com.pokeverse.pokeverse.repository.CardListingRepository;
import com.pokeverse.pokeverse.repository.CustomerRepository;
import com.pokeverse.pokeverse.repository.OrderItemRepository;
import com.pokeverse.pokeverse.repository.ReviewRepository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

@Service
public class ReviewService {

    private final ReviewRepository reviewRepository;
    private final CustomerRepository customerRepository;
    private final CardListingRepository cardListingRepository;
    private final OrderItemRepository orderItemRepository;
    private final EntityManager entityManager;

    public ReviewService(
            ReviewRepository reviewRepository,
            CustomerRepository customerRepository,
            CardListingRepository cardListingRepository,
            OrderItemRepository orderItemRepository,
            EntityManager entityManager) {

        this.reviewRepository = reviewRepository;
        this.customerRepository = customerRepository;
        this.cardListingRepository = cardListingRepository;
        this.orderItemRepository = orderItemRepository;
        this.entityManager = entityManager;
    }

    // Check if this customer is eligible to review a card.
    @Transactional(readOnly = true)
    public boolean canReview(
            Long customerId,
            Long cardListingId) {

        return customerId != null
                && cardListingId != null
                && customerRepository.existsById(customerId)
                && cardListingRepository.existsById(cardListingId)
                && orderItemRepository.hasPurchasedListing(
                        customerId,
                        cardListingId
                )
                && !reviewRepository
                        .existsByCustomerIdAndCardListingId(
                                customerId,
                                cardListingId
                        );
    }

    // CREATE REVIEW
    @Transactional
    public ReviewResponse createReview(
            CreateReviewRequest request) {

        if (request == null
                || request.customerId() == null
                || request.cardListingId() == null) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Missing customer or card listing"
            );
        }

        String comment = validateReview(
                request.rating(),
                request.comment()
        );

        Customer customer = customerRepository
                .findById(request.customerId())
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Customer not found"
                        )
                );

        // Serialize concurrent review submissions
        // for the same customer.
        entityManager.lock(
                customer,
                LockModeType.PESSIMISTIC_WRITE
        );

        CardListing card = cardListingRepository
                .findById(request.cardListingId())
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Card listing not found"
                        )
                );

        // Verify that the customer purchased this card.
        if (!orderItemRepository.hasPurchasedListing(
                customer.getId(),
                card.getId())) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "You can only review cards you have purchased"
            );
        }

        // One review per customer per listing.
        if (reviewRepository
                .existsByCustomerIdAndCardListingId(
                        customer.getId(),
                        card.getId())) {

            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "You have already reviewed this card"
            );
        }

        Review review = new Review();

        review.setCustomer(customer);
        review.setCardListing(card);
        review.setRating(request.rating());
        review.setComment(comment);

        return ReviewResponse.from(
                reviewRepository.saveAndFlush(review)
        );
    }

    // UPDATE AN EXISTING REVIEW
    @Transactional
    public ReviewResponse updateReview(
            Long reviewId,
            UpdateReviewRequest request) {

        if (request == null
                || request.customerId() == null) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Missing customer"
            );
        }

        String comment = validateReview(
                request.rating(),
                request.comment()
        );

        Review review = reviewRepository
                .findByIdForUpdate(reviewId)
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Review not found"
                        )
                );

        // Only the customer who owns the review can edit it.
        if (!review.getCustomer()
                .getId()
                .equals(request.customerId())) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "Review belongs to another customer"
            );
        }

        review.setRating(request.rating());
        review.setComment(comment);

        return ReviewResponse.from(
                reviewRepository.saveAndFlush(review)
        );
    }

    // VALIDATE RATING AND COMMENT
    private String validateReview(
            Integer rating,
            String comment) {

        if (rating == null
                || rating < 1
                || rating > 5) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Choose a rating from 1 to 5"
            );
        }

        if (comment == null
                || comment.trim().isEmpty()) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Enter a review comment"
            );
        }

        String cleaned = comment.trim();

        if (cleaned.length() > 2000) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Comment must be 2,000 characters or fewer"
            );
        }

        return cleaned;
    }

    // GET ONE REVIEW
    @Transactional(readOnly = true)
    public ReviewResponse getReview(Long reviewId) {

        Review review = reviewRepository
                .findById(reviewId)
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Review not found"
                        )
                );

        return ReviewResponse.from(review);
    }

    // GET ALL REVIEWS FOR A CARD
    @Transactional(readOnly = true)
    public List<ReviewResponse> getCardReviews(
            Long cardListingId) {

        if (!cardListingRepository.existsById(
                cardListingId)) {

            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Card listing not found"
            );
        }

        return reviewRepository
                .findByCardListingIdOrderByCreatedAtDesc(
                        cardListingId
                )
                .stream()
                .map(ReviewResponse::from)
                .toList();
    }

    // GET ALL REVIEWS BY A CUSTOMER
    @Transactional(readOnly = true)
    public List<ReviewResponse> getCustomerReviews(
            Long customerId) {

        if (!customerRepository.existsById(customerId)) {

            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Customer not found"
            );
        }

        return reviewRepository
                .findByCustomerIdOrderByCreatedAtDesc(
                        customerId
                )
                .stream()
                .map(ReviewResponse::from)
                .toList();
    }
}
