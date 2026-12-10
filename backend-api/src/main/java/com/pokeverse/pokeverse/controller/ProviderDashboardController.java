package com.pokeverse.pokeverse.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.pokeverse.pokeverse.dto.ReviewReplyRequest;
import com.pokeverse.pokeverse.dto.ReviewResponse;
import com.pokeverse.pokeverse.dto.SalesStatistics;
import com.pokeverse.pokeverse.entity.CardListing;
import com.pokeverse.pokeverse.service.ProviderService;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ProviderDashboardController {

    private final ProviderService service;

    public ProviderDashboardController(ProviderService service) {
        this.service = service;
    }

    @GetMapping("/seller/profile/{providerId}/statistics")
    public String statistics(
            @PathVariable Long providerId,
            Model model) {

        SalesStatistics statistics = service.statistics(providerId);

        model.addAttribute("providerId", providerId);
        model.addAttribute("totalOrders", statistics.totalSales());
        model.addAttribute("totalRevenue", statistics.totalRevenue());
        model.addAttribute("packsSold", statistics.cardsSold());
        model.addAttribute("uniqueCustomers", statistics.uniqueCustomers());

        return "provider/statistics";
    }

    @GetMapping("/seller/profile/{providerId}/reviews")
    public String reviews(
            @PathVariable Long providerId,
            Model model) {

        addReviewData(model, providerId, service.listReviews(providerId));

        return "provider/reviews";
    }

    @PostMapping("/seller/profile/{providerId}/reviews/{reviewId}/reply")
    public String saveReply(
            @PathVariable Long providerId,
            @PathVariable Long reviewId,
            @Valid @ModelAttribute("form") ReviewReplyRequest form,
            BindingResult result,
            Model model,
            HttpServletResponse response,
            RedirectAttributes redirectAttributes) {

        List<ReviewResponse> savedReviews = service.listReviews(providerId);

        ReviewResponse existing = savedReviews.stream()
                .filter(review -> reviewId.equals(review.id()))
                .findFirst()
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Review not found for your shop."));

        if (result.hasErrors()) {
            response.setStatus(HttpStatus.BAD_REQUEST.value());

            addReviewData(model, providerId, savedReviews);

            model.addAttribute(
                    "error", "Enter a reply between 1 and 2,000 characters.");
            model.addAttribute("draftReviewId", reviewId);
            model.addAttribute("draftReply", form.sellerReply());

            return "provider/reviews";
        }

        try {
            boolean creating = existing.sellerReply() == null;

            service.reply(providerId, reviewId, form, creating);

            redirectAttributes.addFlashAttribute(
                    "notice",
                    creating ? "Reply posted." : "Reply updated.");

        } catch (ResponseStatusException exception) {
            int status = exception.getStatusCode().value();

            if (status != HttpStatus.CONFLICT.value()
                    && status != HttpStatus.NOT_FOUND.value()) {
                throw exception;
            }

            redirectAttributes.addFlashAttribute(
                    "error",
                    "The review changed. Refresh the page and try again.");
        }

        return "redirect:/seller/profile/" + providerId + "/reviews";
    }

    private void addReviewData(
            Model model,
            Long providerId,
            List<ReviewResponse> reviews) {

        Map<String, String> packNames = new HashMap<>();

        for (CardListing listing : service.listCards(providerId)) {
            packNames.put(listing.getId().toString(), listing.getName());
        }

        model.addAttribute("providerId", providerId);
        model.addAttribute("reviews", reviews);
        model.addAttribute("packNames", packNames);
    }
}
