
## Title
> PokeVerse

## Team Members
> Ziyad Abdelhamid

> Anuraj Subedi

## Description
> PokeVerse is an online Pokémon card marketplace connecting customers and sellers. Customers can register, browse and search cards, purchase products, view order history, and leave reviews. Providers can manage their profiles, card listings, inventory, sales statistics, and customer reviews.

> PokeVerse uses Java, Spring Boot MVC, FreeMarker, Spring Data JPA, and Neon PostgreSQL. Controllers handle requests, services manage business logic, and repositories communicate with the database. The application uses session-based authentication and is deployed on Render using Docker.

> Live Application: https://pokeverse-fk54.onrender.com

## App Functions

1. Customer (the user with the customer role):
    1. Create/modify customer profile - Customers can register, log in and out, and update their name, email, and shipping address.
    2. Browse and search Pokémon cards - Customers can view available listings, search by name, filter by category and price, and sort products.
    3. Purchase Pokémon cards - Customers can add products to their cart, update quantities, and complete checkout. Orders are saved, inventory is updated, and customers can view their purchase history. No online payment is processed.
    4. Write reviews for purchased products - Customers can rate purchased cards from 1 to 5 stars, leave comments, and view seller replies.
    5. Beginner tutorial - Customers can access a beginner guide to Pokémon card collecting.

2. Provider (the user with the provider role):
    1. Create/modify/remove provider profile - Providers can register, log in and out, edit their shop information, and remove their profile when it has no listings.
    2. Create services - Providers can create Pokémon pack listings with a name, description, condition, price, stock, and optional image URL.
    3. Manage inventory - Providers can edit their listings, update stock, and remove eligible listings. Purchased listings are preserved to protect customer history.
    4. View customer statistics - Providers can view total orders, revenue, packs sold, and unique customers based on purchases from their shop.
    5. Reply to reviews - Providers can read buyer reviews and post or update seller replies that customers can view.

## Project Folders

1. backend-api - Spring Boot application, REST APIs, Maven, and Docker configuration.
    1. src/main/java/com/pokeverse/pokeverse/controller - Handles Customer and Provider HTTP requests.
    2. src/main/java/com/pokeverse/pokeverse/service - Business logic and validation.
    3. src/main/java/com/pokeverse/pokeverse/repository - Database access using Spring Data JPA.
    4. src/main/java/com/pokeverse/pokeverse/entity - Database entities and relationships.
    5. src/main/java/com/pokeverse/pokeverse/dto - API request and response objects.
    6. src/main/java/com/pokeverse/pokeverse/config - Application security and configuration.
    7. src/main/resources/templates - Customer and Provider FreeMarker pages.
    8. src/main/resources/static - CSS, images, and other static resources.
    9. README.md - Backend API documentation and implementation details.

2. docs - Software requirements (SRS), UML class diagram, testing plan, and presentation materials.

3. high-fidelity-prototype - Initial HTML, CSS, and JavaScript frontend prototype.
