<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Shop Cards | PokeVerse</title>

    <link rel="icon"
          type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.shop-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
            color: #111827;
        }

        [hidden] {
            display: none !important;
        }

        /* NAVIGATION */
        .shop-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .shop-page .logo img {
            height: 52px;
            width: auto;
        }

        .shop-page .navbar nav {
            gap: 26px;
        }

        .shop-page .navbar nav a {
            font-size: 15px;
        }

        .shop-page .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .shop-page .nav-buttons {
            gap: 10px;
        }

        .shop-page .nav-buttons form {
            margin: 0;
        }

        .shop-page .login-btn,
        .shop-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            cursor: pointer;
        }

        /* PAGE CONTAINER */
        .shop-page .shop-main {
            width: 100%;
            max-width: 1320px;
            margin: 0 auto;
            padding: 42px 28px 80px;
            flex: 1;
            text-align: left;
        }

        /* HERO */
        .shop-hero {
            margin-bottom: 34px;
        }

        .shop-eyebrow {
            color: #e63946;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1.8px;
            margin: 0 0 10px;
        }

        .shop-hero h1 {
            margin: 0 0 12px;
            color: #111827;
            font-size: clamp(30px, 3vw, 40px);
            line-height: 1.2;
            letter-spacing: -0.8px;
        }

        .shop-description {
            color: #64748b;
            font-size: 15px;
            line-height: 1.7;
            margin: 0 0 23px;
        }

        /* SEARCH BAR */
        .shop-search {
            display: flex;
            align-items: stretch;
            gap: 12px;
            max-width: 760px;
        }

        .search-input-wrap {
            flex: 1;
            min-width: 0;
            position: relative;
        }

        .search-input-wrap svg {
            position: absolute;
            left: 17px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            pointer-events: none;
        }

        .shop-search input {
            width: 100%;
            height: 52px;
            padding: 12px 16px 12px 49px;
            border: 1px solid #d6dce5;
            border-radius: 11px;
            background: white;
            font-family: inherit;
            font-size: 15px;
            color: #111827;
            outline: none;
        }

        .shop-search input:focus {
            border-color: #e63946;
            box-shadow: 0 0 0 3px
                rgba(230,57,70,0.10);
        }

        .shop-search button {
            min-width: 120px;
            padding: 0 23px;
            border: none;
            border-radius: 11px;
            background: #e63946;
            color: white;
            font-family: inherit;
            font-size: 15px;
            font-weight: 800;
            cursor: pointer;
        }

        .shop-search button:hover {
            background: #c92f3b;
        }

        /* MAIN LAYOUT */
        .shop-layout {
            display: grid;
            grid-template-columns: 245px minmax(0, 1fr);
            gap: 27px;
            align-items: start;
        }

        /* FILTER SIDEBAR */
        .shop-filters {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            padding: 23px;
            box-shadow: 0 5px 20px
                rgba(15,23,42,0.03);
        }

        .filters-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 12px;
        }

        .filters-top h2 {
            margin: 0;
            color: #111827;
            font-size: 20px;
        }

        .clear-filters {
            padding: 0;
            border: none;
            background: transparent;
            color: #e63946;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
        }

        .clear-filters:hover {
            text-decoration: underline;
        }

        .filter-section {
            border-top: 1px solid #edf0f4;
            padding: 15px 0;
        }

        .filter-section summary {
            cursor: pointer;
            color: #263244;
            font-size: 14px;
            font-weight: 800;
            list-style-position: outside;
        }

        .filter-options {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-top: 18px;
        }

        .filter-options label {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            color: #526174;
            font-size: 13px;
            line-height: 1.5;
        }

        .filter-options input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin: 0;
            accent-color: #e63946;
            flex-shrink: 0;
        }

        /* RESULTS AREA */
        .shop-results {
            min-width: 0;
        }

        .results-toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 18px;
            margin-bottom: 21px;
            flex-wrap: wrap;
        }

        .results-heading h2 {
            margin: 0 0 6px;
            font-size: 23px;
            color: #111827;
        }

        .results-count {
            font-size: 13px;
            color: #64748b;
            margin: 0;
        }

        .sort-control {
            display: flex;
            align-items: center;
            gap: 11px;
            color: #64748b;
            font-size: 13px;
            font-weight: 600;
        }

        .sort-control select {
            min-height: 42px;
            padding: 9px 13px;
            border: 1px solid #d6dce5;
            border-radius: 9px;
            background: white;
            color: #334155;
            font-family: inherit;
            font-size: 13px;
            cursor: pointer;
        }

        /* PRODUCT GRID */
        .product-grid {
            display: grid;
            grid-template-columns:
                repeat(3, minmax(0, 1fr));
            gap: 20px;
        }

        /* PRODUCT CARDS */
        .product-card {
            display: flex;
            flex-direction: column;
            min-width: 0;
            overflow: hidden;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            box-shadow: 0 5px 18px
                rgba(15,23,42,0.04);
            transition:
                transform 0.2s,
                box-shadow 0.2s;
        }

        .product-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 28px
                rgba(15,23,42,0.09);
        }

        .product-image {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 220px;
            padding: 20px;
            background: #f8f9fc;
            border-bottom: 1px solid #edf0f5;
        }

        .product-image img {
            display: block;
            max-width: 100%;
            max-height: 180px;
            width: auto;
            height: auto;
            object-fit: contain;
            transition: transform 0.2s;
        }

        .product-card:hover .product-image img {
            transform: scale(1.035);
        }

        .product-stock-badge {
            position: absolute;
            top: 14px;
            left: 14px;
            padding: 6px 10px;
            border-radius: 6px;
            background: #dcfce7;
            color: #166534;
            font-size: 11px;
            font-weight: 800;
        }

        .product-stock-badge.out {
            background: #fee2e2;
            color: #991b1b;
        }

        .product-body {
            display: flex;
            flex-direction: column;
            flex: 1;
            padding: 20px;
        }

        .product-category {
            margin: 0 0 9px;
            color: #e63946;
            font-size: 11px;
            letter-spacing: 0.9px;
            font-weight: 800;
            text-transform: uppercase;
        }

        .product-name {
            margin: 0 0 12px;
            color: #111827;
            font-size: 18px;
            font-weight: 800;
            line-height: 1.4;
            overflow-wrap: anywhere;
        }

        .product-condition {
            margin: 0 0 13px;
            color: #64748b;
            font-size: 13px;
            line-height: 1.5;
        }

        .product-bottom {
            margin-top: auto;
        }

        .product-price {
            margin: 0 0 15px;
            color: #111827;
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        .product-price.unavailable {
            font-size: 15px;
            color: #64748b;
        }

        .product-form {
            margin: 0;
        }

        .add-cart-btn {
            width: 100%;
            min-height: 45px;
            padding: 12px 16px;
            border: 0;
            border-radius: 9px;
            background: #e63946;
            color: white;
            font-family: inherit;
            font-size: 14px;
            font-weight: 800;
            cursor: pointer;
            transition: background 0.2s;
        }

        .add-cart-btn:hover {
            background: #c92f3b;
        }

        .add-cart-btn:disabled {
            background: #e5e7eb;
            color: #64748b;
            cursor: not-allowed;
        }

        /* EMPTY STATES */
        .shop-empty {
            grid-column: 1 / -1;
            background: white;
            border: 1px dashed #cbd5e1;
            border-radius: 15px;
            padding: 55px 25px;
            text-align: center;
        }

        .shop-empty h3 {
            margin: 0 0 11px;
            color: #111827;
            font-size: 22px;
        }

        .shop-empty p {
            margin: 0 0 20px;
            color: #64748b;
            font-size: 14px;
        }

        .shop-empty a {
            display: inline-block;
            padding: 11px 19px;
            border-radius: 8px;
            background: #e63946;
            color: white;
            font-weight: 700;
            font-size: 13px;
        }

        .shop-notice {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 24px;
            font-size: 14px;
            line-height: 1.5;
        }

        .shop-error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        .shop-success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
        }

        /* FOOTER */
        .shop-page footer.shop-footer {
            margin-top: auto;
            min-height: 0;
            padding: 14px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            gap: 8px 20px;
            background: #111827;
        }

        .shop-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .shop-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* RESPONSIVE */
        @media (max-width: 1100px) {
            .product-grid {
                grid-template-columns:
                    repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 850px) {
            .shop-layout {
                grid-template-columns: 1fr;
            }

            .shop-filters {
                padding: 20px;
            }

            .shop-main {
                padding-left: 20px;
                padding-right: 20px;
            }

            .shop-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .shop-page .navbar nav {
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }
        }

        @media (max-width: 580px) {
            .shop-page .shop-main {
                padding: 28px 15px 55px;
            }

            .shop-hero h1 {
                font-size: 30px;
            }

            .shop-search {
                flex-direction: column;
            }

            .shop-search button {
                height: 46px;
            }

            .product-grid {
                grid-template-columns: 1fr;
            }

            .product-image {
                height: 230px;
            }

            .results-toolbar {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</head>

<body class="shop-page">

    <!-- NAVIGATION -->
    <header class="navbar">

        <a href="/customer" class="logo">
            <img src="/images/PokeVerse-logo.png"
                 alt="PokeVerse Logo">
        </a>

        <nav>
            <a href="/customer">Home</a>

            <a href="/customer/search"
               aria-current="page">
                Shop Cards
            </a>

            <a href="/customer/cart">Cart</a>

            <a href="/customer/orders">Orders</a>

            <a href="/customer/tutorial">Tutorial</a>
        </nav>

        <div class="nav-buttons">

            <#if loggedIn?? && loggedIn>

                <a href="/customer/profile"
                   class="login-btn">
                    Account
                </a>

                <form action="/customer/logout"
                      method="post">
                    <button type="submit"
                            class="login-btn">
                        Log Out
                    </button>
                </form>

            <#else>

                <a href="/customer/login"
                   class="login-btn">
                    Login
                </a>

                <a href="/register"
                   class="signup-btn">
                    Sign Up
                </a>

            </#if>

        </div>

    </header>

    <!-- MAIN CONTENT -->
    <main class="shop-main">

        <!-- HERO AND SEARCH -->
        <section class="shop-hero">

            <p class="shop-eyebrow">
                POKEVERSE MARKETPLACE
            </p>

            <h1>Find Your Next Pokémon Card</h1>

            <p class="shop-description">
                Discover Pokémon cards and collections.
                Browse available listings or search
                for something specific.
            </p>

            <form class="shop-search"
                  action="/customer/search"
                  method="get">

                <div class="search-input-wrap">

                    <svg width="20"
                         height="20"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="2"
                         stroke-linecap="round"
                         aria-hidden="true">
                        <circle cx="11" cy="11" r="7"/>
                        <path d="m20 20-4-4"/>
                    </svg>

                    <input
                        type="search"
                        name="search"
                        value="${search!''}"
                        placeholder="Search Pokémon cards..."
                        aria-label="Search Pokémon cards">

                </div>

                <button type="submit">
                    Search
                </button>

            </form>

        </section>

        <!-- FEEDBACK -->
        <#if error??>
            <div class="shop-notice shop-error"
                 role="alert">
                ${error}
            </div>
        </#if>

        <#if success??>
            <div class="shop-notice shop-success"
                 role="status">
                ${success}
            </div>
        </#if>

        <!-- FILTERS + PRODUCTS -->
        <div class="shop-layout">

            <!-- FILTER SIDEBAR -->
            <aside class="shop-filters">

                <div class="filters-top">
                    <h2>Filters</h2>

                    <button type="button"
                            id="clear-filters"
                            class="clear-filters">
                        Clear all
                    </button>
                </div>

                <!-- PRODUCT TYPE -->
                <details class="filter-section" open>

                    <summary>Product Type</summary>

                    <div class="filter-options">

                        <label>
                            <input
                                type="checkbox"
                                data-filter="type"
                                value="collection box">
                            Collection Box
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="type"
                                value="elite trainer box">
                            Elite Trainer Box
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="type"
                                value="promo collection">
                            Promo Collection
                        </label>

                    </div>
                </details>

                <!-- PRICE -->
                <details class="filter-section" open>

                    <summary>Price Range</summary>

                    <div class="filter-options">

                        <label>
                            <input
                                type="checkbox"
                                data-filter="price"
                                value="under25">
                            Under $25
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="price"
                                value="25to50">
                            $25 – $50
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="price"
                                value="50to100">
                            $50 – $100
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="price"
                                value="100plus">
                            $100+
                        </label>

                    </div>
                </details>

                <!-- COLLECTION -->
                <details class="filter-section">

                    <summary>Collection</summary>

                    <div class="filter-options">

                        <label>
                            <input
                                type="checkbox"
                                data-filter="collection"
                                value="30th celebration">
                            30th Celebration
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="collection"
                                value="promo collections">
                            Promo Collections
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="collection"
                                value="trainer boxes">
                            Trainer Boxes
                        </label>

                    </div>
                </details>

                <!-- CONDITION -->
                <details class="filter-section">

                    <summary>Condition</summary>

                    <div class="filter-options">

                        <label>
                            <input
                                type="checkbox"
                                data-filter="condition"
                                value="new">
                            New
                        </label>

                        <label>
                            <input
                                type="checkbox"
                                data-filter="condition"
                                value="near mint">
                            Near Mint
                        </label>

                    </div>
                </details>

            </aside>

            <!-- RESULTS -->
            <section class="shop-results">

                <div class="results-toolbar">

                    <div class="results-heading">
                        <h2>Pokémon Products</h2>

                        <p class="results-count"
                           id="results-count"
                           aria-live="polite">
                            ${cards?size} products
                        </p>
                    </div>

                    <!-- SORTING -->
                    <label class="sort-control">
                        Sort by

                        <select id="sort-select"
                                aria-label="Sort cards">

                            <option value="featured">
                                Featured
                            </option>

                            <option value="price-low">
                                Price: Low to High
                            </option>

                            <option value="price-high">
                                Price: High to Low
                            </option>

                            <option value="name">
                                Name: A-Z
                            </option>

                        </select>

                    </label>

                </div>

                <!-- PRODUCT GRID -->
                <div class="product-grid" id="card-grid">

                    <#if cards?has_content>

                        <#list cards as card>

                            <article
                                class="product-card"
                                data-name="${card.name!''}"
                                data-description="${card.description!''}"
                                data-condition="${card.condition!''}"
                                data-price="<#if card.price??>${card.price?c}</#if>">

                                <!-- PRODUCT IMAGE -->
                                <div class="product-image">

                                    <#if card.stock??
                                         && card.stock gt 0>

                                        <span class="product-stock-badge">
                                            In stock
                                        </span>

                                    <#else>

                                        <span class="product-stock-badge out">
                                            Out of stock
                                        </span>

                                    </#if>

                                    <#if (card.imageUrl)?has_content
                                        && (card.imageUrl?starts_with("/")
                                            || card.imageUrl?starts_with("https://")
                                            || card.imageUrl?starts_with("http://"))
                                        && !card.imageUrl?contains("example.com")>

                                        <img
                                            src="${card.imageUrl}"
                                            alt="${card.name!'Pokémon card'}"
                                            loading="lazy"
                                            onerror="this.onerror=null;this.src='/images/poke.png';">

                                    <#else>

                                        <img
                                            src="/images/poke.png"
                                            alt="Pokémon card image unavailable"
                                            loading="lazy">

                                    </#if>

                                </div>

                                <!-- PRODUCT INFORMATION -->
                                <div class="product-body">

                                    <p class="product-category">
                                        Pokémon TCG
                                    </p>

                                    <h3 class="product-name">
                                        ${card.name!'Unnamed card'}
                                    </h3>

                                    <p class="product-condition">
                                        Condition:
                                        ${card.condition!'Not specified'}
                                    </p>

                                    <div class="product-bottom">

                                        <!-- PRICE -->
                                        <#if card.price??>

                                            <p class="product-price">
                                                $${card.price?string["0.00"]}
                                            </p>

                                        <#else>

                                            <p class="product-price unavailable">
                                                Price unavailable
                                            </p>

                                        </#if>

                                        <!-- ADD TO CART -->
                                        <form
                                            class="product-form"
                                            action="/customer/cart/add"
                                            method="post">

                                            <input
                                                type="hidden"
                                                name="cardListingId"
                                                value="${card.id?c}">

                                            <input
                                                type="hidden"
                                                name="quantity"
                                                value="1">

                                            <#if card.stock??
                                                 && card.stock gt 0
                                                 && card.price??>

                                                <button
                                                    class="add-cart-btn"
                                                    type="submit">
                                                    Add to Cart
                                                </button>

                                            <#else>

                                                <button
                                                    class="add-cart-btn"
                                                    type="button"
                                                    disabled>
                                                    Unavailable
                                                </button>

                                            </#if>

                                        </form>

                                    </div>
                                </div>

                            </article>

                        </#list>

                    <#else>

                        <!-- NO DATABASE RESULTS -->
                        <div class="shop-empty">

                            <h3>No Pokémon cards found</h3>

                            <p>
                                Try another search or
                                browse all available cards.
                            </p>

                            <a href="/customer/search">
                                View All Cards
                            </a>

                        </div>

                    </#if>

                </div>

                <!-- NO MATCHING FILTERS -->
                <div class="shop-empty"
                     id="filter-empty"
                     hidden>

                    <h3>No matching products</h3>

                    <p>
                        No cards match your selected filters.
                        Try clearing them.
                    </p>

                    <button
                        type="button"
                        id="empty-clear"
                        class="add-cart-btn"
                        style="max-width:200px;">
                        Clear Filters
                    </button>

                </div>

            </section>

        </div>

    </main>

    <!-- FOOTER -->
    <footer class="shop-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

    <!-- FILTERING AND SORTING -->
    <script>
        const grid =
            document.getElementById("card-grid");

        const cards = Array.from(
            grid.querySelectorAll(".product-card")
        );

        const filterPanel =
            document.querySelector(".shop-filters");

        const sortSelect =
            document.getElementById("sort-select");

        const filterEmpty =
            document.getElementById("filter-empty");

        const resultsCount =
            document.getElementById("results-count");

        const clearButton =
            document.getElementById("clear-filters");

        const emptyClearButton =
            document.getElementById("empty-clear");

        // Read selected checkboxes.
        function selected(group) {
            return Array.from(
                filterPanel.querySelectorAll(
                    'input[data-filter="' + group + '"]:checked'
                ),
                input => input.value
            );
        }

        // Check whether a price matches a range.
        function priceMatches(price, range) {
            if (!Number.isFinite(price)) {
                return false;
            }

            if (range === "under25") {
                return price < 25;
            }

            if (range === "25to50") {
                return price >= 25 && price < 50;
            }

            if (range === "50to100") {
                return price >= 50 && price < 100;
            }

            if (range === "100plus") {
                return price >= 100;
            }

            return false;
        }

        // Decide whether a product matches all filters.
        function matchesFilters(card) {
            const name =
                card.dataset.name.toLowerCase();

            const description =
                card.dataset.description.toLowerCase();

            const searchableText =
                name + " " + description;

            const condition =
                card.dataset.condition.toLowerCase().trim();

            const price =
                card.dataset.price === ""
                    ? NaN
                    : Number(card.dataset.price);

            // PRICE
            const prices = selected("price");

            if (
                prices.length > 0 &&
                !prices.some(range =>
                    priceMatches(price, range)
                )
            ) {
                return false;
            }

            // CONDITION
            const conditions = selected("condition");

            if (
                conditions.length > 0 &&
                !conditions.includes(condition)
            ) {
                return false;
            }

            // PRODUCT TYPE
            // Uses the listing name and description.
            const types = selected("type");

            if (
                types.length > 0 &&
                !types.some(type =>
                    searchableText.includes(type)
                )
            ) {
                return false;
            }

            // COLLECTION
            const collections = selected("collection");

            if (
                collections.length > 0 &&
                !collections.some(collection =>
                    searchableText.includes(collection) ||
                    (
                        collection === "trainer boxes" &&
                        searchableText.includes("trainer box")
                    ) ||
                    (
                        collection === "promo collections" &&
                        searchableText.includes("promo")
                    )
                )
            ) {
                return false;
            }

            return true;
        }

        // Read numeric price for sorting.
        function getPrice(card) {
            if (card.dataset.price === "") {
                return null;
            }

            const price = Number(card.dataset.price);

            return Number.isFinite(price)
                ? price
                : null;
        }

        // Update the product grid.
        function updateResults() {
            const visible = cards.filter(matchesFilters);
            const sorted = [...visible];

            if (sortSelect.value === "price-low") {
                sorted.sort((a, b) => {
                    const first = getPrice(a);
                    const second = getPrice(b);

                    if (first === null) return 1;
                    if (second === null) return -1;

                    return first - second;
                });
            }

            else if (sortSelect.value === "price-high") {
                sorted.sort((a, b) => {
                    const first = getPrice(a);
                    const second = getPrice(b);

                    if (first === null) return 1;
                    if (second === null) return -1;

                    return second - first;
                });
            }

            else if (sortSelect.value === "name") {
                sorted.sort((a, b) =>
                    a.dataset.name.localeCompare(
                        b.dataset.name
                    )
                );
            }

            // Hide all cards first.
            cards.forEach(card => {
                card.hidden = true;
            });

            // Reorder and show matching cards.
            sorted.forEach(card => {
                grid.appendChild(card);
                card.hidden = false;
            });

            // Show empty state only when filters
            // hide existing database results.
            filterEmpty.hidden =
                cards.length === 0 ||
                visible.length > 0;

            // Update result count.
            resultsCount.textContent =
                visible.length +
                (
                    visible.length === 1
                        ? " product found"
                        : " products found"
                );
        }

        // Clear all selected filters.
        function clearFilters() {
            filterPanel
                .querySelectorAll(
                    'input[type="checkbox"]'
                )
                .forEach(input => {
                    input.checked = false;
                });

            sortSelect.value = "featured";

            updateResults();
        }

        // Event listeners.
        filterPanel.addEventListener(
            "change",
            updateResults
        );

        sortSelect.addEventListener(
            "change",
            updateResults
        );

        clearButton.addEventListener(
            "click",
            clearFilters
        );

        emptyClearButton.addEventListener(
            "click",
            clearFilters
        );

        // Initial display.
        updateResults();
    </script>

</body>
</html>
