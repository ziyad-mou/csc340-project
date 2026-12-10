**Project Name:** PokeVerse - Pokemon Card Marketplace
**Version:** CSC 340 Final Iteration
**Date:** December 9, 2026
**Purpose:** Document test scenarios for PokeVerse Customer and Provider use cases and key non-functional requirements.
 
## Actors
- Provider P: A seller who manages their profile, card listings, inventory, sales statistics, and replies to customer reviews.
- Customer C: A buyer who creates a profile, browses cards, completes purchases, and submits reviews.
- Service S: A Pokémon card or pack listing offered by a provider.
 
## Use Cases
#### 1. Customer: US-CUST-001 — Register & manage profile (SRS US-1)
1. Customer C1 registers a new profile with a name, email, and password.
2. C1 edits their name, email, or shipping address, saves, and refreshes the page.
3. C1 logs out and signs back in.
- **Expected Outcome:** The profile is created and C1 is signed in. Saved changes remain after refreshing, and valid login succeeds.
 
#### 2. Customer: US-CUST-002 — Browse & search cards (SRS US-2)
1. Customer C1 opens Shop Cards and searches for a Pokémon product by name.
2. C1 filters cards by product type, condition, or price range, sorts by price, and checks the results.
3. C1 searches for a name that does not exist.
- **Expected Outcome:** Matching cards appear, and a clear empty state appears when no products match.
 
#### 3. Customer: US-CUST-003 — Shopping cart & checkout (SRS US-3, US-11)
1. C1 adds an available card to their cart and updates its quantity.
2. C1 verifies the total and completes checkout.
- **Expected Outcome:** Cart totals are correct, and the order confirmation appears after purchase.
 
#### 4. Customer: US-CUST-004 — Order history (SRS US-4)
1. C1 opens the Orders page after checkout.
2. C1 expands an order to view product names, quantities, prices, and total.
- **Expected Outcome:** The purchased cards and amounts are displayed correctly.
 
#### 5. Customer: US-CUST-005 — Reviews & tutorial (SRS US-12, US-5)
1. C1 clicks Review on an order, selects a purchased card, and submits a rating and comment.
2. C1 attempts to review the same card again and opens the Tutorial page.
- **Expected Outcome:** The review is saved, duplicate reviews are prevented, and the Tutorial page loads.
 
#### 6. Provider: US-PROV-001 — Register & manage profile
1. Provider P1 registers with a shop name, email, password, and biography.
2. P1 edits their profile, saves the changes, and refreshes the page.
3. P1 logs out and signs back in.
4. A temporary provider P2 creates a profile without listings and removes it.
- **Expected Outcome:** Profile changes remain saved, valid login succeeds, and removing an eligible profile ends its session. The removed account cannot sign in.
 
#### 7. Provider: US-PROV-002 — Create & manage listings
1. P1 creates listing S1 with a name, description, condition, price, stock, and optional image URL.
2. P1 edits S1's price and stock, saves, and refreshes Inventory.
3. Customer C1 searches for S1 in Shop Cards.
4. P1 creates a temporary listing S2, cancels removal once, and then confirms removal.
- **Expected Outcome:** S1 appears in both seller inventory and customer shopping with the saved values. Cancelling preserves S2; confirming removes it.
 
#### 8. Provider: US-PROV-003 — View sales statistics
1. P1 records S1's stock and the current sales statistics.
2. C1 purchases two packs from S1 at $12.50 each.
3. P1 refreshes Inventory and Statistics.
- **Expected Outcome:** Stock decreases by two, total orders increase by one, revenue increases by $25.00, and packs sold increase by two. Unique customers increase only if C1 has not previously purchased from P1.
 
#### 9. Provider: US-PROV-004 — Read & reply to reviews
1. C1 reviews a purchased product belonging to P1.
2. P1 opens Buyer reviews and submits a seller reply.
3. P1 updates the reply, and C1 refreshes the customer review page.
- **Expected Outcome:** The updated reply is saved and visible to both actors. The customer's original rating and comment remain unchanged.
 
#### 10. Provider: US-PROV-005 — Preserve purchase history
1. P1 attempts to remove S1 after it has been purchased.
2. P1 attempts to remove their profile while it still owns listings.
- **Expected Outcome:** Both operations are blocked, and existing listings, orders, reviews, and statistics remain available.
 
## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)
 
### Performance Requirements
 
**Scenario P1: Card search results display within 3 seconds**
- **Setup:** Server under typical load with several provider listings
- **Steps:**
  1. Measure the time for Shop Cards to display search results
  2. Repeat 10 times
- **Expected Outcome:** Search results display within 3 seconds, as required by the SRS
 
**Scenario P2: Inventory and statistics reflect purchases**
- **Setup:** P1 has an available listing, and C1 has a valid cart.
- **Steps:**
  1. C1 completes checkout.
  2. P1 refreshes Inventory and Statistics.
- **Expected Outcome:** Stock and sales totals reflect the completed purchase on refresh.
 
### Security & Privacy Requirements
 
**Scenario S1: Provider session and ownership**
- **Setup:** P1 has an account and an existing listing.
- **Steps:**
  1. While logged out, attempt to open P1's seller pages.
  2. Sign in as P1 and attempt to open another provider's private pages.
- **Expected Outcome:** Logged-out requests redirect to seller login, and requests for another provider's private information are denied.
 
**Scenario S2: Protect customer orders and reviews**
- **Setup:** C1 has a saved order and a review for P1's listing.
- **Steps:**
  1. Request C1's private order API while signed in as P1 or without a customer session.
  2. P1 updates the seller reply and checks the original buyer feedback.
- **Expected Outcome:** Private order access is denied without the matching customer session. Seller replies do not overwrite the buyer's rating or comment.
 
**Scenario S3: Protect customer profiles**
- **Setup:** Customers C1 and C2 have accounts.
- **Steps:**
  1. Without logging in, request C1's profile API.
  2. Sign in as C2 and request C1's profile API.
- **Expected Outcome:** The first request returns 401 and the second returns 403. C1's profile is not shown or changed.
 
### Usability Requirements
 
**Scenario U1: Provider navigation**
- **Setup:** P1 starts from the shared home page.
- **Steps:**
  1. Open Seller Center and sign in.
  2. Use the navigation links to open Profile, Inventory, Statistics, and Buyer reviews.
- **Expected Outcome:** P1 can reach each provider feature through the interface without manually entering IDs or URLs.
 
**Scenario U2: Provider action feedback**
- **Setup:** P1 is signed in with an existing listing.
- **Steps:**
  1. Save a valid listing or profile change.
  2. Submit invalid inventory information or attempt to remove a purchased listing.
- **Expected Outcome:** Successful changes receive confirmation, and invalid or blocked operations display a clear message.
 
**Scenario U3: New customer's first cart item**
- **Setup:** A new user opens the PokeVerse home page.
- **Steps:**
  1. Create an account.
  2. Search for a card on Shop Cards.
  3. Add the card to the cart.
- **Expected Outcome:** The user completes all three steps within 5 minutes without help, as required by the SRS.
 
