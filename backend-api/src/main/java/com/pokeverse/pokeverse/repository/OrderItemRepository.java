
package com.pokeverse.pokeverse.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.pokeverse.pokeverse.entity.OrderItem;

public interface OrderItemRepository
        extends JpaRepository<OrderItem, Long> {

    List<OrderItem> findByOrderId(Long orderId);

    boolean existsByCardListingId(Long cardListingId);

    // A customer can review only a listing they purchased.
    // Cancelled orders do not count.
    @Query("""
            select case when count(i) > 0 then true else false end
            from OrderItem i
            join i.order o
            where o.customer.id = :customerId
              and i.cardListing.id = :cardListingId
              and o.status <> 'CANCELLED'
            """)
    boolean hasPurchasedListing(
            @Param("customerId") Long customerId,
            @Param("cardListingId") Long cardListingId
    );

    // Existing Provider sales functionality.
    @Query("""
            select i from OrderItem i
            join fetch i.order o
            join fetch o.customer
            join fetch i.cardListing c
            where c.providerId = :providerId
              and o.status <> 'CANCELLED'
            """)
    List<OrderItem> findSalesByProviderId(
            @Param("providerId") Long providerId
    );
}
