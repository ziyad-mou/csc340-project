## Title
> PokeVerse

## Team Members
> Ziyad Abdelhamid

> Anuraj Subedi

## Description
> PokeVerse is an online marketplace that connects Pokémon card collectors with sellers. The app helps collectors discover Pokémon cards that match their interests and allows sellers to offer cards through their own listings. Customers can browse available cards, subscribe to services, and leave reviews, while providers can manage their profiles, create card listings, view customer statistics, and respond to reviews.

## App Functions

1. Customer (the user with the customer role):
    1. Create/modify customer profile - Customers can create a collector profile and update their personal information and collecting preferences.
    2. View available services - Customers can browse available Pokémon card listings from different sellers.
    3. Subscribe to available services - Customers can subscribe to available seller services or card listings that interest them.
    4. Write reviews for subscribed services - Customers can write reviews about services they have subscribed to.

2. Provider (the user with the provider role):
    1. Create/modify/remove provider profile - Providers can register, log in and out, edit their shop information, and remove their profile when it has no listings.
    2. Create services - Providers can create Pokémon pack listings with a name, description, condition, price, stock, and optional image URL.
    3. Manage inventory - Providers can edit their listings, update stock, and remove eligible listings. Purchased listings are preserved to protect customer history.
    4. View customer statistics - Providers can view total orders, revenue, packs sold, and unique customers based on purchases from their shop.
    5. Reply to reviews - Providers can read buyer reviews and post or update seller replies that customers can view.

## Project Folders

1. backend-api - The Spring Boot application, Maven Wrapper, and deployment configuration.
    1. src/main/java/com/pokeverse/pokeverse/controller - Customer and Provider page controllers and REST API controllers.
    2. src/main/java/com/pokeverse/pokeverse/service - Application logic and validation.
    3. src/main/java/com/pokeverse/pokeverse/repository - Database access through Spring Data JPA.
    4. src/main/java/com/pokeverse/pokeverse/entity - Shared database entities.
    5. src/main/java/com/pokeverse/pokeverse/dto - Request and response objects.
    6. src/main/java/com/pokeverse/pokeverse/config - Provider session and ownership protection.
    7. src/main/resources/templates - Customer and Provider FreeMarker pages.
    8. src/main/resources/static - Stylesheets, images, and static files.
2. docs - Requirements, UML class diagram, testing plan, and presentation materials.
3. high-fidelity-prototype - The earlier HTML, CSS, and JavaScript prototype.