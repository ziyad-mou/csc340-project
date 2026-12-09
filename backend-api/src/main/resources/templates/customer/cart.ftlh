<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Your Cart | PokeVerse</title>

    <link rel="icon"
          type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.cart-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
            color: #111827;
        }

        /* NAVIGATION */
        .cart-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .cart-page .logo img {
            height: 52px;
            width: auto;
        }

        .cart-page .navbar nav {
            gap: 26px;
        }

        .cart-page .navbar nav a {
            font-size: 15px;
        }

        .cart-page .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .cart-page .nav-buttons {
            gap: 10px;
        }

        .cart-page .nav-buttons form {
            margin: 0;
        }

        .cart-page .login-btn,
        .cart-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            cursor: pointer;
        }

        /* MAIN */
        .cart-page main.cart-main {
            width: 100%;
            max-width: 1320px;
            margin: 0 auto;
            padding: 42px 28px 80px;
            flex: 1;
            text-align: left;
        }

        /* PAGE HEADING */
        .cart-heading {
            margin-bottom: 32px;
        }

        .cart-eyebrow {
            color: #e63946;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1.8px;
            margin: 0 0 10px;
        }

        .cart-heading h1 {
            margin: 0 0 12px;
            color: #111827;
            font-size: clamp(30px, 3vw, 40px);
            line-height: 1.2;
            letter-spacing: -0.8px;
        }

        .cart-description {
            margin: 0;
            color: #64748b;
            font-size: 15px;
            line-height: 1.7;
        }

        /* LAYOUT */
        .cart-layout {
            display: grid;
            grid-template-columns:
                minmax(0, 1fr) 335px;
            gap: 27px;
            align-items: start;
        }

        .cart-products {
            min-width: 0;
        }

        /* PRODUCTS HEADING */
        .products-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }

        .products-heading h2 {
            font-size: 23px;
            color: #111827;
            margin: 0;
        }

        .item-count {
            padding: 8px 13px;
            border-radius: 20px;
            background: #e9edf4;
            color: #475569;
            font-size: 12px;
            font-weight: 800;
        }

        /* PRODUCT CARD */
        .cart-item {
            display: grid;
            grid-template-columns:
                125px minmax(0, 1fr) 105px 100px;
            align-items: center;
            gap: 22px;

            padding: 24px;
            margin-bottom: 18px;

            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;

            box-shadow:
                0 5px 18px rgba(15,23,42,0.04);
        }

        /* PRODUCT IMAGE */
        .cart-item-image {
            display: flex;
            align-items: center;
            justify-content: center;

            width: 125px;
            height: 135px;

            padding: 12px;
            border-radius: 12px;
            background: #f8f9fc;
            border: 1px solid #edf0f5;
        }

        .cart-item-image img {
            display: block;
            max-width: 100%;
            max-height: 100%;
            width: auto;
            height: auto;
            object-fit: contain;
        }

        /* PRODUCT DETAILS */
        .cart-item-info {
            min-width: 0;
        }

        .cart-category {
            margin: 0 0 8px;
            color: #e63946;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.8px;
            text-transform: uppercase;
        }

        .cart-item-info h3 {
            margin: 0 0 12px;
            color: #111827;
            font-size: 18px;
            font-weight: 800;
            line-height: 1.4;
            overflow-wrap: anywhere;
        }

        .cart-meta {
            margin: 5px 0;
            color: #64748b;
            font-size: 13px;
            line-height: 1.5;
        }

        .stock-available {
            color: #16834a;
            font-weight: 700;
        }

        .stock-unavailable {
            color: #dc2626;
            font-weight: 700;
        }

        /* REMOVE */
        .remove-form {
            margin: 15px 0 0;
        }

        .remove-btn {
            border: none;
            padding: 0;
            background: none;
            color: #dc3545;
            font-family: inherit;
            font-size: 13px;
            font-weight: 800;
            cursor: pointer;
        }

        .remove-btn:hover {
            text-decoration: underline;
        }

        /* QUANTITY */
        .quantity-control {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .quantity-form {
            display: flex;
            flex-direction: column;
            gap: 9px;
            width: 100%;
            margin: 0;
        }

        .quantity-form label {
            color: #64748b;
            font-size: 12px;
            font-weight: 700;
        }

        .quantity-form input {
            width: 100%;
            height: 42px;
            padding: 8px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            background: white;
            color: #111827;
            font-family: inherit;
            font-size: 15px;
            text-align: center;
            outline: none;
        }

        .quantity-form input:focus {
            border-color: #e63946;
            box-shadow:
                0 0 0 3px rgba(230,57,70,0.10);
        }

        .update-btn {
            width: 100%;
            height: 35px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            background: #f8fafc;
            color: #374151;
            font-family: inherit;
            font-size: 12px;
            font-weight: 800;
            cursor: pointer;
        }

        .update-btn:hover {
            background: #e9edf4;
        }

        /* PRICE */
        .cart-item-price {
            color: #111827;
            font-size: 19px;
            font-weight: 800;
            white-space: nowrap;
            text-align: right;
        }

        /* ORDER SUMMARY */
        .order-summary {
            position: sticky;
            top: 98px;

            padding: 28px;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;

            box-shadow:
                0 5px 20px rgba(15,23,42,0.04);
        }

        .order-summary h2 {
            color: #111827;
            font-size: 22px;
            margin: 0 0 24px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            gap: 14px;
            padding: 12px 0;
            color: #64748b;
            font-size: 14px;
        }

        .summary-row strong {
            color: #111827;
            font-weight: 800;
            white-space: nowrap;
        }

        .summary-total {
            border-top: 1px solid #e5e7eb;
            margin-top: 12px;
            padding-top: 23px;
            font-size: 17px;
            color: #111827;
            font-weight: 800;
        }

        .summary-total strong {
            font-size: 26px;
            color: #111827;
        }

        .demo-note {
            margin-top: 18px;
            padding: 15px;
            background: #f8fafc;
            border: 1px solid #edf0f5;
            border-radius: 10px;
            color: #64748b;
            font-size: 12px;
            line-height: 1.7;
        }

        /* CHECKOUT BUTTON */
        .checkout-btn {
            display: block;
            width: 100%;
            margin-top: 24px;
            padding: 16px;

            border: none;
            border-radius: 9px;

            background: #e63946;
            color: white;

            text-align: center;
            font-size: 15px;
            font-weight: 800;
            cursor: pointer;
        }

        .checkout-btn:hover {
            background: #c92f3b;
            color: white;
        }

        .checkout-disabled {
            background: #e5e7eb;
            color: #64748b;
            cursor: not-allowed;
        }

        .checkout-disabled:hover {
            background: #e5e7eb;
            color: #64748b;
        }

        .continue-shopping {
            display: block;
            margin-top: 18px;
            color: #64748b;
            font-size: 13px;
            font-weight: 700;
            text-align: center;
        }

        .continue-shopping:hover {
            color: #e63946;
        }

        /* EMPTY CART */
        .cart-empty {
            padding: 65px 25px;
            background: white;
            border: 1px dashed #cbd5e1;
            border-radius: 15px;
            text-align: center;
        }

        .empty-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 75px;
            height: 75px;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #fff1f2;
            color: #e63946;
        }

        .cart-empty h2 {
            margin: 0 0 12px;
            color: #111827;
            font-size: 25px;
        }

        .cart-empty p {
            margin: 0 auto 25px;
            color: #64748b;
            font-size: 14px;
            line-height: 1.7;
        }

        .browse-btn {
            display: inline-block;
            padding: 13px 23px;
            border-radius: 9px;
            background: #e63946;
            color: white;
            font-size: 14px;
            font-weight: 800;
        }

        .browse-btn:hover {
            background: #c92f3b;
            color: white;
        }

        /* MESSAGES */
        .cart-message {
            padding: 15px 19px;
            margin: 0 0 25px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            line-height: 1.5;
        }

        .cart-success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
        }

        .cart-error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        /* FOOTER */
        .cart-page footer.cart-footer {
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

        .cart-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .cart-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* RESPONSIVE */
        @media (max-width: 1150px) {
            .cart-item {
                grid-template-columns:
                    105px minmax(0, 1fr) 90px;
                gap: 16px;
            }

            .cart-item-image {
                width: 105px;
                height: 120px;
            }

            .cart-item-price {
                grid-column: 3;
                text-align: center;
                font-size: 17px;
            }

            .quantity-control {
                grid-column: 3;
                grid-row: 1;
            }
        }

        @media (max-width: 950px) {
            .cart-layout {
                grid-template-columns: 1fr;
            }

            .order-summary {
                position: static;
            }
        }

        @media (max-width: 650px) {
            .cart-page main.cart-main {
                padding: 28px 15px 55px;
            }

            .cart-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .cart-page .navbar nav {
                justify-content: center;
                flex-wrap: wrap;
                gap: 16px;
            }

            .cart-heading h1 {
                font-size: 30px;
            }

            .cart-item {
                grid-template-columns:
                    90px minmax(0, 1fr);
                gap: 15px;
                padding: 18px;
            }

            .cart-item-image {
                width: 90px;
                height: 105px;
            }

            .cart-item-info h3 {
                font-size: 16px;
            }

            .quantity-control {
                grid-column: 1;
                grid-row: auto;
            }

            .cart-item-price {
                grid-column: 2;
                text-align: right;
            }

            .order-summary {
                padding: 23px;
            }
        }
    </style>
</head>

<body class="cart-page">

    <!-- NAVIGATION -->
    <header class="navbar">

        <a href="/customer" class="logo">
            <img
                src="/images/PokeVerse-logo.png"
                alt="PokeVerse Logo">
        </a>

        <nav>
            <a href="/customer">Home</a>
            <a href="/customer/search">Shop Cards</a>

            <a href="/customer/cart"
               aria-current="page">
                Cart
            </a>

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

                    <button
                        type="submit"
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

    <!-- MAIN CART PAGE -->
    <main class="cart-main">

        <!-- PAGE HEADING -->
        <section class="cart-heading">

            <p class="cart-eyebrow">
                POKEVERSE MARKETPLACE
            </p>

            <h1>Your Shopping Cart</h1>

            <p class="cart-description">
                Review your Pokémon cards,
                adjust quantities, and proceed
                to checkout when you're ready.
            </p>

        </section>

        <!-- SUCCESS MESSAGE -->
        <#if success??>
            <div class="cart-message cart-success"
                 role="status">
                ${success}
            </div>
        </#if>

        <!-- ERROR MESSAGE -->
        <#if error??>
            <div class="cart-message cart-error"
                 role="alert">
                ${error}
            </div>
        </#if>

        <!-- CART CONTENT -->
        <div class="cart-layout">

            <!-- LEFT COLUMN -->
            <section class="cart-products">

                <div class="products-heading">

                    <h2>Cart Items</h2>

                    <span class="item-count">
                        ${cartItems?size}
                        <#if cartItems?size == 1>
                            Product
                        <#else>
                            Products
                        </#if>
                    </span>

                </div>

                <#if cartItems?has_content>

                    <!-- PRODUCT LOOP -->
                    <#list cartItems as item>

                        <article class="cart-item">

                            <!-- IMAGE -->
                            <div class="cart-item-image">

                                <#if (item.cardListing.imageUrl)?has_content
                                    && (item.cardListing.imageUrl?starts_with("/")
                                        || item.cardListing.imageUrl?starts_with("https://")
                                        || item.cardListing.imageUrl?starts_with("http://"))
                                    && !item.cardListing.imageUrl?contains("example.com")>

                                    <img
                                        src="${item.cardListing.imageUrl}"
                                        alt="${item.cardListing.name}"
                                        onerror="this.onerror=null;this.src='/images/poke.png';">

                                <#else>

                                    <img
                                        src="/images/poke.png"
                                        alt="Pokémon product image unavailable">

                                </#if>

                            </div>

                            <!-- PRODUCT DETAILS -->
                            <div class="cart-item-info">

                                <p class="cart-category">
                                    Pokémon TCG
                                </p>

                                <h3>
                                    ${item.cardListing.name}
                                </h3>

                                <p class="cart-meta">
                                    Condition:
                                    ${item.cardListing.condition!'Not specified'}
                                </p>

                                <p class="cart-meta">

                                    <#if item.cardListing.stock??
                                         && item.cardListing.stock gt 0>

                                        <span class="stock-available">
                                            In stock:
                                            ${item.cardListing.stock?c}
                                        </span>

                                    <#else>

                                        <span class="stock-unavailable">
                                            Out of stock
                                        </span>

                                    </#if>

                                </p>

                                <!-- REMOVE ITEM -->
                                <form
                                    class="remove-form"
                                    action="/customer/cart/remove"
                                    method="post">

                                    <input
                                        type="hidden"
                                        name="cartItemId"
                                        value="${item.id?c}">

                                    <button
                                        class="remove-btn"
                                        type="submit">
                                        Remove Item
                                    </button>

                                </form>

                            </div>

                            <!-- QUANTITY UPDATE -->
                            <div class="quantity-control">

                                <form
                                    class="quantity-form"
                                    action="/customer/cart/update"
                                    method="post">

                                    <input
                                        type="hidden"
                                        name="cartItemId"
                                        value="${item.id?c}">

                                    <label
                                        for="quantity-${item.id?c}">
                                        Quantity
                                    </label>

                                    <input
                                        id="quantity-${item.id?c}"
                                        type="number"
                                        name="quantity"
                                        min="1"
                                        <#if item.cardListing.stock??
                                             && item.cardListing.stock gt 0>
                                            max="${item.cardListing.stock?c}"
                                        </#if>
                                        value="${item.quantity?c}"
                                        required>

                                    <button
                                        class="update-btn"
                                        type="submit">
                                        Update
                                    </button>

                                </form>

                            </div>

                            <!-- ITEM TOTAL -->
                            <div class="cart-item-price">

                                $${(item.cardListing.price *
                                    item.quantity)?string["0.00"]}

                            </div>

                        </article>

                    </#list>

                <#else>

                    <!-- EMPTY CART -->
                    <div class="cart-empty">

                        <div class="empty-icon" aria-hidden="true">
                            <svg
                                width="35"
                                height="35"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="1.8"
                                stroke-linecap="round"
                                stroke-linejoin="round">

                                <circle cx="9" cy="21" r="1"/>
                                <circle cx="20" cy="21" r="1"/>
                                <path
                                    d="M1 1h4l2.5 14h12l2-10H6"/>

                            </svg>
                        </div>

                        <h2>Your cart is empty</h2>

                        <p>
                            You haven't added any Pokémon
                            cards to your cart yet.
                        </p>

                        <a href="/customer/search"
                           class="browse-btn">
                            Explore Cards
                        </a>

                    </div>

                </#if>

            </section>

            <!-- RIGHT COLUMN: ORDER SUMMARY -->
            <aside class="order-summary">

                <h2>Order Summary</h2>

                <div class="summary-row">

                    <span>Products</span>

                    <strong>
                        ${cartItems?size}
                    </strong>

                </div>

                <div class="summary-row">

                    <span>Subtotal</span>

                    <strong>
                        $${subtotal?string["0.00"]}
                    </strong>

                </div>

                <div class="summary-row">

                    <span>Shipping</span>

                    <strong>
                        $0.00
                    </strong>

                </div>

                <div class="summary-row">

                    <span>Tax</span>

                    <strong>
                        Not calculated
                    </strong>

                </div>

                <div class="summary-row summary-total">

                    <span>Total</span>

                    <strong>
                        $${subtotal?string["0.00"]}
                    </strong>

                </div>

                

                <!-- CHECKOUT -->
                <#if cartItems?has_content>

                    <a
                        href="/customer/checkout"
                        class="checkout-btn">

                        Proceed to Checkout

                    </a>

                <#else>

                    <span
                        class="checkout-btn checkout-disabled"
                        aria-disabled="true">

                        Add Cards to Checkout

                    </span>

                </#if>

                <!-- CONTINUE SHOPPING -->
                <a
                    href="/customer/search"
                    class="continue-shopping">

                    ← Continue Shopping

                </a>

            </aside>

        </div>

    </main>

    <!-- COMPACT FOOTER -->
    <footer class="cart-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

</body>
</html>
