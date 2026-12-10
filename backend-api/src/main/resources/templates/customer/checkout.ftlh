<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | PokeVerse</title>
    <link rel="icon" type="image/png" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        :root {
            --red: #e63946;
            --red-dark: #c82b39;
            --ink: #162033;
            --muted: #64748b;
            --line: #e5e9f0;
            --page-bg: #f5f7fb;
        }

        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: var(--page-bg);
        }

        .navbar nav a[aria-current="page"] { color: var(--red); }
        .nav-buttons form { margin: 0; }
        .nav-buttons button { cursor: pointer; }

        main.checkout-page {
            width: 100%;
            max-width: 1360px;
            margin: 0 auto;
            padding: 48px 36px 90px;
            flex: 1;
            text-align: left;
        }

        .checkout-intro {
            display: flex;
            justify-content: space-between;
            align-items: end;
            gap: 30px;
            margin-bottom: 32px;
        }

        .checkout-eyebrow {
            margin: 0 0 11px;
            color: var(--red);
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2.2px;
        }

        main.checkout-page h1 {
            margin: 0 0 11px;
            font-size: clamp(34px, 3.4vw, 49px);
            line-height: 1.1;
            letter-spacing: -1.5px;
            color: var(--ink);
        }

        .checkout-subtitle {
            margin: 0;
            color: var(--muted);
            font-size: 16px;
            line-height: 1.6;
        }

        .checkout-steps {
            display: flex;
            gap: 10px;
            align-items: center;
            padding-bottom: 8px;
            flex-shrink: 0;
        }

        .checkout-step {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #8290a4;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
        }

        .step-circle {
            display: grid;
            place-items: center;
            width: 29px;
            height: 29px;
            border-radius: 50%;
            background: #e8ecf2;
            color: #64748b;
            font-size: 13px;
        }

        .checkout-step.finished .step-circle {
            background: #e6f5ed;
            color: #16834a;
        }

        .checkout-step.active {
            color: var(--ink);
        }

        .checkout-step.active .step-circle {
            background: var(--red);
            color: white;
        }

        .step-line {
            width: 30px;
            height: 2px;
            background: #e1e6ee;
        }

        .checkout-grid {
            display: grid;
            grid-template-columns:
                minmax(0, 1.65fr) minmax(340px, 0.95fr);
            align-items: start;
            gap: 26px;
        }

        .checkout-left {
            display: grid;
            gap: 22px;
            min-width: 0;
        }

        .checkout-panel {
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 18px;
            box-shadow: 0 5px 22px rgba(17, 24, 39, 0.035);
            overflow: hidden;
        }

        .panel-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
            padding: 25px 28px 20px;
        }

        .panel-title-wrap {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .panel-icon {
            width: 44px;
            height: 44px;
            display: grid;
            place-items: center;
            background: #fff1f2;
            color: var(--red);
            border-radius: 12px;
            flex-shrink: 0;
        }

        main.checkout-page h2 {
            margin: 0;
            font-size: 20px;
            font-weight: 800;
            line-height: 1.25;
            color: var(--ink);
        }

        .panel-note {
            margin: 4px 0 0;
            font-size: 13px;
            color: var(--muted);
        }

        .edit-link {
            color: var(--red-dark);
            font-size: 14px;
            font-weight: 800;
        }

        .edit-link:hover {
            text-decoration: underline;
        }

        .panel-body {
            padding: 0 28px 27px;
        }

        .customer-strip {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .info-block {
            border: 1px solid #edf0f5;
            border-radius: 12px;
            padding: 16px 18px;
            background: #fbfcfe;
            min-width: 0;
        }

        .info-label {
            display: block;
            margin-bottom: 7px;
            color: #7a8799;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.3px;
            text-transform: uppercase;
        }

        .info-value {
            color: var(--ink);
            font-size: 15px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        .address-card {
            display: flex;
            gap: 15px;
            padding: 19px;
            background: #fbfcfe;
            border: 1px solid #e9edf3;
            border-radius: 13px;
        }

        .address-dot {
            width: 11px;
            height: 11px;
            border: 3px solid var(--red);
            border-radius: 50%;
            margin-top: 5px;
            flex-shrink: 0;
        }

        .address-name {
            font-size: 16px;
            font-weight: 800;
            color: var(--ink);
            margin: 0 0 7px;
        }

        .address-lines {
            margin: 0;
            color: #4b5563;
            font: inherit;
            font-size: 15px;
            line-height: 1.75;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .missing-address {
            padding: 18px;
            border: 1px solid #fdba74;
            border-radius: 12px;
            background: #fff7ed;
            color: #92400e;
            line-height: 1.6;
        }

        .missing-address a {
            color: #9a3412;
            font-weight: 800;
            text-decoration: underline;
        }

        .products-list {
            padding: 0 28px 8px;
        }

        .product-row {
            display: grid;
            grid-template-columns: 90px minmax(0, 1fr) auto;
            align-items: center;
            gap: 20px;
            padding: 20px 0;
            border-top: 1px solid var(--line);
        }

        .product-img {
            width: 90px;
            height: 100px;
            object-fit: contain;
            padding: 9px;
            border-radius: 12px;
            background: #f4f6fa;
            border: 1px solid #eef0f5;
        }

        .product-title {
            color: var(--ink);
            margin: 0 0 9px;
            font-size: 17px;
            line-height: 1.3;
            font-weight: 800;
        }

        .product-meta {
            color: var(--muted);
            font-size: 14px;
            margin: 5px 0;
        }

        .product-amount {
            color: var(--ink);
            font-weight: 800;
            font-size: 17px;
            white-space: nowrap;
        }

        .summary-panel {
            position: sticky;
            top: 98px;
        }

        .summary-inner {
            padding: 29px;
        }

        .summary-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
        }

        .summary-count {
            font-size: 12px;
            background: #f1f3f8;
            border-radius: 50px;
            padding: 7px 11px;
            color: #4b5563;
            font-weight: 800;
        }

        .summary-line {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            gap: 12px;
            padding: 12px 0;
            font-size: 15px;
            color: #526077;
        }

        .summary-line strong {
            color: var(--ink);
            font-weight: 750;
            white-space: nowrap;
        }

        .summary-divider {
            border: 0;
            height: 1px;
            background: var(--line);
            margin: 14px 0 20px;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            gap: 14px;
            align-items: baseline;
            color: var(--ink);
            font-weight: 800;
            font-size: 17px;
        }

        .summary-total strong {
            font-size: 30px;
            letter-spacing: -1px;
        }

        .summary-caption {
            font-size: 12px;
            color: var(--muted);
            margin: 9px 0 0;
        }

        .demo-notice {
            margin-top: 24px;
            padding: 15px 16px;
            border-radius: 12px;
            background: #f5f7fa;
            border: 1px solid #e8ecf2;
            font-size: 13px;
            line-height: 1.65;
            color: #536176;
        }

        .demo-notice strong {
            display: block;
            margin-bottom: 4px;
            color: var(--ink);
            font-size: 14px;
        }

        .checkout-submit,
        .address-cta {
            display: block;
            width: 100%;
            border: 0;
            border-radius: 11px;
            background: var(--red);
            color: white;
            padding: 17px 18px;
            margin-top: 23px;
            font: inherit;
            font-size: 16px;
            font-weight: 800;
            text-align: center;
            cursor: pointer;
            box-shadow: 0 6px 14px rgba(230, 57, 70, 0.18);
        }

        .checkout-submit:hover,
        .address-cta:hover {
            background: var(--red-dark);
        }

        .checkout-submit:disabled {
            opacity: 0.7;
            cursor: wait;
        }

        .back-cart {
            display: block;
            text-align: center;
            color: #5c6a7d;
            font-size: 14px;
            font-weight: 700;
            margin-top: 18px;
        }

        .back-cart:hover {
            color: var(--red);
        }

        .checkout-error {
            margin-bottom: 22px;
            padding: 17px 20px;
            border: 1px solid #fecaca;
            border-radius: 12px;
            background: #fff1f2;
            color: #991b1b;
            font-size: 15px;
        }

        /* ADD AN ADDRESS DURING CHECKOUT */
        .address-intro {
            margin: 0 0 18px;
            color: var(--muted);
            font-size: 15px;
            line-height: 1.6;
        }

        .address-form {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .address-form .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .address-form .form-group {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .address-form label {
            font-size: 14px;
            font-weight: 700;
            color: #374151;
        }

        .address-form input {
            width: 100%;
            box-sizing: border-box;
            min-height: 48px;
            padding: 11px 14px;
            border: 1px solid #d1d5db;
            border-radius: 9px;
            background: white;
            color: var(--ink);
            font: inherit;
            font-size: 15px;
        }

        .address-form input:focus {
            outline: none;
            border-color: var(--red);
            box-shadow: 0 0 0 3px rgba(230, 57, 70, 0.12);
        }

        .address-error {
            margin: 14px 0 0;
            color: #991b1b;
            font-size: 14px;
            font-weight: 700;
        }

        footer {
            margin-top: auto;
        }

        @media (max-width: 1050px) {
            main.checkout-page {
                padding: 38px 24px 70px;
            }

            .checkout-grid {
                grid-template-columns: minmax(0, 1fr) 340px;
                gap: 18px;
            }

            .checkout-intro {
                align-items: start;
            }

            .checkout-steps {
                display: none;
            }
        }

        @media (max-width: 790px) {
            .checkout-grid {
                grid-template-columns: 1fr;
            }

            .summary-panel {
                position: static;
            }

            .navbar {
                flex-wrap: wrap;
                gap: 12px;
                justify-content: center;
            }

            .navbar nav {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }
        }

        @media (max-width: 520px) {
            main.checkout-page {
                padding: 28px 14px 60px;
            }

            .panel-top {
                padding: 19px 18px 15px;
            }

            .panel-body {
                padding: 0 18px 19px;
            }

            .address-form .form-row {
                grid-template-columns: 1fr;
            }

            .products-list {
                padding: 0 18px 4px;
            }

            .customer-strip {
                grid-template-columns: 1fr;
                gap: 10px;
            }

            .product-row {
                grid-template-columns: 65px minmax(0, 1fr);
                gap: 12px;
            }

            .product-img {
                width: 65px;
                height: 78px;
                padding: 5px;
            }

            .product-amount {
                grid-column: 2;
                font-size: 15px;
            }

            .product-title {
                font-size: 15px;
            }

            .summary-inner {
                padding: 22px;
            }

            .panel-title-wrap {
                gap: 10px;
            }

            .panel-icon {
                width: 38px;
                height: 38px;
            }
        }
    </style>
</head>

<body>

    <!-- NAVIGATION -->
    <header class="navbar">
        <a href="/customer/search" class="logo">
            <img src="/images/PokeVerse-logo.png"
                 alt="PokeVerse Logo">
        </a>

        <nav>
            <a href="/customer/search">Shop Cards</a>
            <a href="/customer/cart">Cart</a>
            <a href="/customer/orders">Orders</a>
            <a href="/customer/profile">Account</a>
        </nav>

        <div class="nav-buttons">
            <form action="/customer/logout" method="post">
                <button class="login-btn" type="submit">
                    Log Out
                </button>
            </form>
        </div>
    </header>

    <!-- MAIN CHECKOUT PAGE -->
    <main class="checkout-page">

        <div class="checkout-intro">
            <div>
                <p class="checkout-eyebrow">
                    POKEVERSE / CHECKOUT
                </p>

                <h1>Review your order</h1>

                <p class="checkout-subtitle">
                    One last look before adding these
                    cards to your collection.
                </p>
            </div>

            <div class="checkout-steps"
                 aria-label="Checkout progress">

                <div class="checkout-step finished">
                    <span class="step-circle">&#10003;</span>
                    Cart
                </div>

                <span class="step-line"></span>

                <div class="checkout-step active">
                    <span class="step-circle">2</span>
                    Review
                </div>

                <span class="step-line"></span>

                <div class="checkout-step">
                    <span class="step-circle">3</span>
                    Complete
                </div>
            </div>
        </div>

        <!-- ERROR MESSAGE -->
        <#if error??>
            <div class="checkout-error" role="alert">
                ${error}
            </div>
        </#if>

        <div class="checkout-grid">

            <!-- LEFT COLUMN -->
            <div class="checkout-left">

                <!-- CONTACT DETAILS -->
                <section class="checkout-panel"
                         aria-labelledby="customer-title">

                    <div class="panel-top">
                        <div class="panel-title-wrap">

                            <span class="panel-icon"
                                  aria-hidden="true">
                                <svg width="22" height="22"
                                     viewBox="0 0 24 24"
                                     fill="none"
                                     stroke="currentColor"
                                     stroke-width="1.8"
                                     stroke-linecap="round"
                                     stroke-linejoin="round">
                                    <circle cx="12" cy="8" r="4"/>
                                    <path d="M4 21v-2a8 8 0 0 1 16 0v2"/>
                                </svg>
                            </span>

                            <div>
                                <h2 id="customer-title">
                                    Contact details
                                </h2>
                                <p class="panel-note">
                                    Who's placing this order?
                                </p>
                            </div>
                        </div>

                        <a href="/customer/profile"
                           class="edit-link">
                            Edit account
                        </a>
                    </div>

                    <div class="panel-body customer-strip">

                        <div class="info-block">
                            <span class="info-label">
                                Full name
                            </span>
                            <span class="info-value">
                                ${customerName}
                            </span>
                        </div>

                        <div class="info-block">
                            <span class="info-label">
                                Email address
                            </span>
                            <span class="info-value">
                                ${customerEmail}
                            </span>
                        </div>

                    </div>

                </section>

                <!-- DELIVERY ADDRESS -->
                <section class="checkout-panel"
                         aria-labelledby="shipping-title">

                    <div class="panel-top">
                        <div class="panel-title-wrap">

                            <span class="panel-icon"
                                  aria-hidden="true">
                                <svg width="22" height="22"
                                     viewBox="0 0 24 24"
                                     fill="none"
                                     stroke="currentColor"
                                     stroke-width="1.8"
                                     stroke-linecap="round"
                                     stroke-linejoin="round">
                                    <path d="M20 10c0 5-8 12-8 12S4 15 4 10a8 8 0 1 1 16 0Z"/>
                                    <circle cx="12" cy="10" r="2.5"/>
                                </svg>
                            </span>

                            <div>
                                <h2 id="shipping-title">
                                    Delivery address
                                </h2>
                                <p class="panel-note">
                                    Where your cards would be shipped
                                </p>
                            </div>
                        </div>

                        <#if shippingAddress?has_content>
                            <a href="/customer/profile"
                               class="edit-link">
                                Edit address
                            </a>
                        </#if>
                    </div>

                    <div class="panel-body">

                        <#if shippingAddress?has_content>

                            <div class="address-card">

                                <span class="address-dot"
                                      aria-hidden="true">
                                </span>

                                <div>
                                    <p class="address-name">
                                        ${customerName}
                                    </p>

                                    <p class="address-lines">${shippingAddress}</p>
                                </div>

                            </div>

                        <#else>

                            <!--
                                No saved address yet. The customer enters it
                                here, and it is saved to their profile when
                                the order is placed. The inputs belong to the
                                place-order form through the form attribute.
                            -->
                            <p class="address-intro">
                                Enter the address for this order.
                                It will also be saved to your account.
                            </p>

                            <div class="address-form">

                                <div class="form-group">
                                    <label for="street">Street Address</label>
                                    <input id="street"
                                           type="text"
                                           form="place-order-form"
                                           maxlength="100"
                                           autocomplete="address-line1"
                                           placeholder="123 Main Street"
                                           required>
                                </div>

                                <div class="form-group">
                                    <label for="unit">Apartment / Suite / Unit</label>
                                    <input id="unit"
                                           type="text"
                                           form="place-order-form"
                                           maxlength="50"
                                           autocomplete="address-line2"
                                           placeholder="Apt 4B (optional)">
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="city">City</label>
                                        <input id="city"
                                               type="text"
                                               form="place-order-form"
                                               maxlength="60"
                                               autocomplete="address-level2"
                                               required>
                                    </div>

                                    <div class="form-group">
                                        <label for="region">State / Province</label>
                                        <input id="region"
                                               type="text"
                                               form="place-order-form"
                                               maxlength="60"
                                               autocomplete="address-level1"
                                               required>
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="postal">ZIP / Postal Code</label>
                                        <input id="postal"
                                               type="text"
                                               form="place-order-form"
                                               maxlength="20"
                                               autocomplete="postal-code"
                                               required>
                                    </div>

                                    <div class="form-group">
                                        <label for="country">Country</label>
                                        <input id="country"
                                               type="text"
                                               form="place-order-form"
                                               maxlength="50"
                                               autocomplete="country-name"
                                               value="United States"
                                               required>
                                    </div>
                                </div>

                            </div>

                            <p id="address-error"
                               class="address-error"
                               role="alert"
                               hidden>
                            </p>

                        </#if>

                    </div>
                </section>

                <!-- POKEMON CARDS -->
                <section class="checkout-panel"
                         aria-labelledby="items-title">

                    <div class="panel-top">

                        <div class="panel-title-wrap">

                            <span class="panel-icon"
                                  aria-hidden="true">
                                <svg width="22" height="22"
                                     viewBox="0 0 24 24"
                                     fill="none"
                                     stroke="currentColor"
                                     stroke-width="1.8"
                                     stroke-linecap="round"
                                     stroke-linejoin="round">
                                    <path d="M5 8h14l1 13H4L5 8Z"/>
                                    <path d="M9 9V6a3 3 0 0 1 6 0v3"/>
                                </svg>
                            </span>

                            <div>
                                <h2 id="items-title">
                                    Your Pokémon cards
                                </h2>
                                <p class="panel-note">
                                    ${cartItems?size} item(s) in this order
                                </p>
                            </div>
                        </div>

                        <a href="/customer/cart"
                           class="edit-link">
                            Edit cart
                        </a>
                    </div>

                    <div class="products-list">

                        <#list cartItems as item>

                            <article class="product-row">

                                <img
                                    class="product-img"
                                    src="${item.cardListing.imageUrl!'/images/poke.png'}"
                                    alt="${item.cardListing.name}"
                                    onerror="this.onerror=null;this.src='/images/poke.png';">

                                <div>
                                    <h3 class="product-title">
                                        ${item.cardListing.name}
                                    </h3>

                                    <p class="product-meta">
                                        Condition:
                                        ${item.cardListing.condition!'Not specified'}
                                    </p>

                                    <p class="product-meta">
                                        Quantity:
                                        <strong>${item.quantity?c}</strong>
                                        &middot;
                                        $${item.cardListing.price?string["0.00"]}
                                        each
                                    </p>
                                </div>

                                <strong class="product-amount">
                                    $${(item.cardListing.price * item.quantity)?string["0.00"]}
                                </strong>

                            </article>

                        </#list>

                    </div>
                </section>

            </div>

            <!-- RIGHT COLUMN: ORDER SUMMARY -->
            <aside class="checkout-panel summary-panel"
                   aria-label="Order summary">

                <div class="summary-inner">

                    <div class="summary-heading">

                        <h2>Order summary</h2>

                        <span class="summary-count">
                            ${cartItems?size} item(s)
                        </span>

                    </div>

                    <div class="summary-line">
                        <span>Items subtotal</span>

                        <strong>
                            $${subtotal?string["0.00"]}
                        </strong>
                    </div>

                    <div class="summary-line">
                        <span>Shipping</span>
                        <strong>$0.00</strong>
                    </div>

                    <div class="summary-line">
                        <span>Tax</span>
                        <strong>Not calculated</strong>
                    </div>

                    <hr class="summary-divider">

                    <div class="summary-total">
                        <span>Total</span>

                        <strong>
                            $${subtotal?string["0.00"]}
                        </strong>
                    </div>

                
                

                    <!-- PLACE ORDER -->
                    <form
                        id="place-order-form"
                        action="/customer/checkout"
                        method="post">

                        <#if !shippingAddress?has_content>
                            <!-- Filled by JavaScript from the address fields -->
                            <input type="hidden"
                                   id="shippingAddress"
                                   name="shippingAddress"
                                   value="">
                        </#if>

                        <button
                            class="checkout-submit"
                            id="place-order-button"
                            type="submit">

                            Place demo order

                        </button>
                    </form>

                    <a href="/customer/cart"
                       class="back-cart">
                        &#8592; Back to cart
                    </a>

                </div>
            </aside>

        </div>
    </main>

    <!-- FOOTER -->
    <footer>
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

    <script>
        const orderForm =
            document.getElementById('place-order-form');

        // Only present when the customer has no saved address.
        const hiddenAddress =
            document.getElementById('shippingAddress');

        const addressError =
            document.getElementById('address-error');

        // Same order and format as the profile page:
        // one line per field, joined with new lines.
        const addressFieldIds = [
            'street',
            'unit',
            'city',
            'region',
            'postal',
            'country'
        ];

        function showAddressError(message) {
            addressError.textContent = message;
            addressError.hidden = false;
        }

        if (orderForm) {
            orderForm.addEventListener('submit', function (event) {

                if (hiddenAddress) {

                    const values = addressFieldIds.map(id =>
                        document.getElementById(id)
                            .value.trim()
                            .replace(/\s+/g, ' ')
                    );

                    const [
                        street,
                        unit,
                        city,
                        region,
                        postal,
                        country
                    ] = values;

                    if (!street || !city || !region
                            || !postal || !country) {

                        event.preventDefault();

                        showAddressError(
                            'Please complete Street Address, City, State, ' +
                            'ZIP / Postal Code, and Country.'
                        );

                        return;
                    }

                    const combined = values.join('\n');

                    // Match the database length limit. Browsers send
                    // each new line as two characters (\r\n).
                    if (combined.replace(/\n/g, '\r\n').length > 255) {

                        event.preventDefault();

                        showAddressError(
                            'The shipping address is too long. ' +
                            'Please shorten it to 255 characters total.'
                        );

                        return;
                    }

                    addressError.hidden = true;
                    hiddenAddress.value = combined;
                }

                const button =
                    document.getElementById('place-order-button');

                button.disabled = true;
                button.textContent = 'Placing your order...';
            });
        }
    </script>

</body>
</html>