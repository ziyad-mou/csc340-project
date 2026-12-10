# Requirements – PokeVerse
 
**Project Name:** PokeVerse  
**Team:** Ziyad Abdelhamid – Customer; Anuraj Subedi – Provider  
**Course:** CSC 340  
**Version:** 2.0 (Final)  
**Date:** 2026-12-10
 
---
 
## 1. Overview
 
**Vision.** PokeVerse is an online marketplace for Pokémon card collectors and sellers. It helps users find Pokémon cards with better affordability and availability while supporting buying, selling, and collecting.
 
**Glossary**
- **Customer / Buyer:** A user who searches for and purchases Pokémon cards.
- **Provider / Seller:** A user who creates card listings and manages inventory.
- **Inventory:** The Pokémon cards a provider currently has available for sale.
- **Card Listing:** A Pokémon card listed for sale.
- **Cart:** The listings and quantities a customer has saved to purchase later.
- **Order:** A completed purchase containing one or more listings.
 
**Primary Users / Roles.**
- **Customer** — Finds and buys Pokémon cards at a good value.
- **Provider** — Lists Pokémon cards and manages inventory.
 
**Scope (this semester).**
- User profile
- Card browsing and search
- Add to cart and checkout
- Purchase history
- Customer reviews
- Beginner tutorial
 
**Out of scope (deferred).**
- Top chase cards
- Personal collection tracking
- Online payment processing
- Order cancellation and shipment tracking
- Other collectibles
- Pokémon clothing
- Binders and notebooks
 
> This document is **requirements-level** and solution-neutral; design decisions (UI layouts, API endpoints, schemas) are documented separately.
 
---
 
## 2. Functional Requirements (User Stories)
 
### 2.1 Customer Stories
 
- **US-1 — Create and Manage an Account**  
  _Story:_ As a customer, I want to create an account, sign in, and update my profile so that my cart, orders, and reviews belong to me.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer creates an account
    Given the customer does not already have an account
    When the customer submits a name, a unique email, and a password of at least 8 characters that matches the confirmation
    Then the customer's profile is created
    And the customer is signed in
 
  Scenario: Customer registers with an email that is already used
    Given another customer already uses the email
    When the customer submits the registration form with that email
    Then the account is not created
    And a message says the email is already registered
 
  Scenario: Customer signs in and out
    Given the customer has an existing account
    When the customer submits the correct email and password
    Then the customer is signed in and can open their cart, orders, and profile
    And logging out ends the session
 
  Scenario: Customer submits invalid login credentials
    Given the customer is on the login page
    When the customer submits a wrong email or password
    Then the customer is not signed in
    And a message says the email or password is invalid
 
  Scenario: Customer updates their profile
    Given the customer is signed in
    When the customer changes their name, email, or shipping address and saves
    Then the changes are saved
    And the updated information appears after refreshing the page
  ```
 
- **US-2 — Browse and Search for Pokémon Cards**  
  _Story:_ As a customer, I want to browse and search Pokémon card listings so that I can find available cards.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer browses all listings
    Given providers have created listings
    When the customer opens Shop Cards
    Then every listing is shown with its name, price, condition, and stock status
 
  Scenario: Customer searches for Pokémon cards
    Given Pokémon cards are available
    When the customer searches for part of a card name in any capitalization
    Then only listings whose names match are shown
 
  Scenario: Customer filters and sorts listings
    Given listings are shown on Shop Cards
    When the customer selects a product type, collection, condition, or price range filter
    Then only listings that match the selected filters are shown
    And the customer can sort the results by price or name
 
  Scenario: No listings match the search
    Given no listing name matches the search text
    When the customer searches
    Then a message says no Pokémon cards were found
  ```
 
- **US-3 — Manage a Shopping Cart**  
  _Story:_ As a customer, I want to add Pokémon cards to my cart and change it so that I can keep track of cards I want to purchase.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer adds a card to the cart
    Given the customer is signed in and viewing a listing that is in stock
    When the customer adds the card to the cart
    Then the card appears in the customer's cart
    And the cart remains saved after the customer logs out and back in
 
  Scenario: Customer adds a card they already have in the cart
    Given the card is already in the customer's cart
    When the customer adds the same card again
    Then the quantity of the existing cart item increases
 
  Scenario: Customer changes or removes a cart item
    Given the customer has items in their cart
    When the customer changes a quantity or removes an item
    Then the cart and subtotal are updated
 
  Scenario: Customer requests more cards than are in stock
    Given a listing has limited stock
    When the customer adds or updates a quantity greater than the stock
    Then the change is rejected
    And a message says there are not enough cards in stock
 
  Scenario: Guest tries to add a card
    Given the customer is not signed in
    When the customer tries to add a card to the cart
    Then the card is not added
    And the customer is asked to log in
  ```
 
- **US-4 — View Purchase History**  
  _Story:_ As a customer, I want to view my purchase history so that I can see cards I previously purchased.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer views purchase history
    Given the customer has previous purchases
    When the customer opens Orders
    Then the customer's orders are shown, newest first
    And each order shows its cards, quantities, prices, and total
 
  Scenario: Customer has no purchases
    Given the customer has not placed an order
    When the customer opens Orders
    Then a message says no order has been placed yet
 
  Scenario: Customer cannot see another customer's orders
    Given the customer is signed in
    When the customer requests another customer's order history
    Then access is denied
  ```
 
- **US-5 — View Beginner Tutorial**  
  _Story:_ As a customer, I want to view a beginner tutorial so that I can learn how to start collecting Pokémon cards and use PokeVerse.  
  _Priority:_ Could  
  _Acceptance:_
  ```gherkin
  Scenario: Customer views the beginner tutorial
    Given the customer is using PokeVerse, signed in or not
    When the customer opens Tutorial
    Then the beginner guide is shown
  ```
 
- **US-11 — Check Out and Place an Order**  
  _Story:_ As a customer, I want to check out my cart so that I can purchase the cards I selected.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer places an order
    Given the customer is signed in, has a shipping address, and has items in stock in their cart
    When the customer reviews the checkout page and places the order
    Then the order is saved with the current card prices and total
    And the stock of each purchased listing decreases by the purchased quantity
    And the cart is emptied
    And an order confirmation is shown
 
  Scenario: Customer checks out without a shipping address
    Given the customer has no shipping address on their profile
    When the customer tries to place the order
    Then the order is not placed
    And the customer is asked to add a shipping address on their profile
 
  Scenario: Stock runs out before checkout
    Given the cart contains more cards than are now in stock
    When the customer tries to place the order
    Then the order is not placed
    And no stock is changed
    And a message explains that there is not enough stock
 
  Scenario: Customer checks out with an empty cart
    Given the customer's cart is empty
    When the customer opens checkout
    Then the customer is returned to the cart with a message that the cart is empty
  ```
 
- **US-12 — Review Purchased Cards**  
  _Story:_ As a customer, I want to rate and review cards I have purchased so that other collectors and the seller can see my feedback.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Customer reviews a purchased card
    Given the customer has purchased a listing and has not reviewed it
    When the customer submits a rating from 1 to 5 and a comment
    Then the review is saved and shown on the listing's review page
 
  Scenario: Customer tries to review a card they did not purchase
    Given the customer has not purchased the listing
    When the customer tries to submit a review
    Then the review is rejected
 
  Scenario: Customer tries to review the same card twice
    Given the customer has already reviewed the listing
    When the customer opens the listing's review page
    Then the review form is not offered
    And a second review for the same listing is rejected
 
  Scenario: Customer reads a seller reply
    Given the seller has replied to a review
    When the customer opens the listing's review page
    Then the seller's reply is shown under the review
  ```
 
### 2.2 Provider Stories
 
- **US-6 — Create a Card Listing**  
  _Story:_ As a provider, I want to create a card listing so that I can make Pokémon cards available for customers.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Provider creates a card listing
    Given the provider is logged in
    When the provider submits a valid name, description, condition, price, and stock
    Then the listing is saved under the provider's account
    And the listing appears in the provider's inventory
    And customers can find the listing while shopping
  ```
 
- **US-7 — Update Inventory**  
  _Story:_ As a provider, I want to edit my listings and update inventory so that customers see accurate product information and availability.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Provider updates a listing
    Given the provider is logged in and owns an existing listing
    When the provider changes the listing details, price, or stock
    Then the updated information is saved
    And the changes remain visible after refreshing the page
 
  Scenario: Provider submits invalid stock
    Given the provider is editing their own listing
    When the provider submits a negative stock quantity
    Then the update is rejected
    And a validation message is displayed
 
  Scenario: Provider removes an eligible listing
    Given the provider owns a listing without customer references
    When the provider confirms removal
    Then the listing is removed from inventory and customer shopping
 
  Scenario: Provider attempts to remove a purchased listing
    Given the provider's listing has been purchased
    When the provider attempts to remove the listing
    Then removal is blocked
    And the customer's purchase history is preserved
  ```
 
- **US-8 — View Sales Statistics**  
  _Story:_ As a provider, I want to view my sales statistics so that I can track my sales activity.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Provider views sales statistics
    Given the provider is logged in
    When the provider opens Statistics
    Then the provider's total orders, revenue, packs sold, and unique customers are displayed
 
  Scenario: Statistics reflect a completed purchase
    Given a customer purchases two packs at $12.50 each from the provider
    When the provider refreshes Statistics
    Then total orders increase by one
    And revenue increases by $25.00
    And packs sold increase by two
    And unique customers increase only if the buyer is new to the provider
  ```
 
- **US-9 — See Reviews from Buyers**  
  _Story:_ As a provider, I want to read and reply to buyer reviews so that I can respond to customer feedback.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Provider views buyer reviews
    Given buyers have submitted reviews for the provider's listings
    When the provider opens Buyer reviews
    Then the buyer ratings and comments are displayed
 
  Scenario: Provider posts or updates a reply
    Given a buyer review belongs to the provider's listing
    When the provider submits a valid seller reply
    Then the reply is saved and can be updated
    And the customer can see the saved reply
    And the buyer's original rating and comment remain unchanged
 
  Scenario: Provider attempts to reply to another provider's review
    Given a review belongs to another provider's listing
    When the provider attempts to reply
    Then the operation is denied
  ```
 
- **US-10 — Manage Provider Account and Profile**  
  _Story:_ As a provider, I want to register, sign in, and manage my shop profile so that my listings and activity belong to my account.  
  _Priority:_ Must  
  _Acceptance:_
  ```gherkin
  Scenario: Provider registers and edits a profile
    Given the provider does not already have an account
    When the provider registers with valid shop information and a unique email
    Then the profile is created and the provider is signed in
    And the provider can edit and save their shop information
 
  Scenario: Provider signs in and out
    Given the provider has an existing account
    When the provider submits valid login credentials
    Then the provider can access their seller pages
    And logging out ends the authenticated session
 
  Scenario: Provider removes an eligible profile
    Given the provider is logged in and owns no listings
    When the provider confirms profile removal
    Then the profile is deleted
    And the provider's session ends
 
  Scenario: Provider attempts to remove a profile with listings
    Given the provider still owns listings
    When the provider attempts to remove their profile
    Then removal is blocked
 
  Scenario: Provider accesses another provider's private pages
    Given the provider is logged in
    When the provider requests another provider's private pages
    Then access is denied
  ```
 
## 3. Non-Functional Requirements
 
- **Performance:** Card search results should display within 3 seconds.
- **Availability/Reliability:** Saved user information should remain available when the user returns.
- **Security/Privacy:** Users should only be able to modify information associated with their own accounts.
- **Usability:** A new user should be able to create an account, search for a card, and add it to the cart within 5 minutes.
 
---
 
## 4. Assumptions, Constraints, and Policies
 
- PokeVerse focuses on Pokémon cards.
- The main user roles are Customer and Provider.
- Other collectibles, clothing, binders, and notebooks are outside the current scope.
 
---
 
## 5. Milestones (course-aligned)
 
- **M1 Requirements** — this file + stories opened as issues.
- **M2 High-fidelity prototype** — core customer/provider flows fully interactive.
- **M3 Design** — architecture, schema, API outline.
- **M4 Backend API** — key endpoints + tests.
- **M5 Increment** — ≥2 use cases end-to-end.
- **M6 Final** — complete system & documentation.
 
---
 
## 6. Change Management
 
- Stories are living artifacts; changes are tracked via repository issues and linked pull requests.
- Major changes should update this SRS.
