
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Orders | PokeVerse</title>
    <link rel="icon" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.orders-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
            color: #111827;
        }

        /* NAVIGATION */
        .orders-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .orders-page .logo img {
            height: 52px;
            width: auto;
        }

        .orders-page .navbar nav {
            gap: 26px;
        }

        .orders-page .navbar nav a {
            font-size: 15px;
        }

        .orders-page .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .orders-page .nav-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .orders-page .nav-buttons form {
            margin: 0;
        }

        .orders-page .login-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
        }

        /* MAIN */
        .orders-page main.orders-main {
            width: 100%;
            max-width: 1320px;
            margin: 0 auto;
            padding: 42px 28px 80px;
            flex: 1;
            text-align: left;
        }

        /* PAGE HEADING */
        .orders-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 22px;
            margin-bottom: 32px;
        }

        .orders-eyebrow {
            margin: 0 0 10px;
            color: #e63946;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1.8px;
        }

        .orders-heading h1 {
            margin: 0 0 12px;
            color: #111827;
            font-size: clamp(30px, 3vw, 40px);
            line-height: 1.2;
        }

        .orders-description {
            margin: 0;
            color: #64748b;
            font-size: 15px;
            line-height: 1.7;
        }

        /* ORDER COUNT */
        .order-count {
            min-width: 145px;
            padding: 15px 24px;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 13px;
            text-align: center;
        }

        .order-count strong {
            display: block;
            color: #111827;
            font-size: 29px;
        }

        .order-count span {
            display: block;
            color: #64748b;
            font-size: 12px;
        }

        /* ORDER CARDS */
        .orders-list {
            display: grid;
            gap: 18px;
        }

        .order-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(15,23,42,0.04);
        }

        .order-top {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 18px;
            padding: 24px 28px 20px;
        }

        .order-label {
            margin: 0 0 8px;
            color: #e63946;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .order-top h2 {
            margin: 0 0 7px;
            color: #111827;
            font-size: 22px;
        }

        .order-date {
            margin: 0;
            color: #64748b;
            font-size: 13px;
        }

        /* TOP RIGHT: STATUS + ONE REVIEW BUTTON */
        .order-top-actions {
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .order-status {
            display: inline-flex;
            align-items: center;
            min-height: 36px;
            padding: 8px 13px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 999px;
            color: #334155;
            font-size: 12px;
            font-weight: 800;
            white-space: nowrap;
        }

        /* SINGLE REVIEW CONTROL */
        .review-picker {
            position: relative;
        }

        .review-picker > summary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            min-height: 36px;
            padding: 8px 15px;
            border: 1px solid #e5c5c9;
            border-radius: 8px;
            background: white;
            color: #d83242;
            font-family: inherit;
            font-size: 13px;
            font-weight: 800;
            cursor: pointer;
            list-style: none;
            user-select: none;
        }

        .review-picker > summary::-webkit-details-marker {
            display: none;
        }

        .review-picker > summary:hover,
        .review-picker[open] > summary {
            background: #fff1f2;
            border-color: #e63946;
        }

        .review-picker > summary:focus-visible {
            outline: 3px solid #fda4af;
            outline-offset: 2px;
        }

        .review-star {
            font-size: 16px;
            line-height: 1;
        }

        /* COMPACT REVIEW MENU */
        .review-picker-panel {
            position: absolute;
            top: calc(100% + 9px);
            right: 0;
            z-index: 20;
            width: 340px;
            max-width: calc(100vw - 40px);
            padding: 14px;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            background: white;
            box-shadow: 0 12px 32px rgba(15,23,42,0.13);
        }

        .review-picker-title {
            margin: 0 0 10px;
            color: #64748b;
            font-size: 12px;
            font-weight: 700;
        }

        .review-choice {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 12px 0;
            border-top: 1px solid #edf0f4;
        }

        .review-choice-name {
            min-width: 0;
            color: #111827;
            font-size: 13px;
            font-weight: 700;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        .review-choice a {
            flex-shrink: 0;
            padding: 7px 12px;
            border-radius: 7px;
            background: #e63946;
            color: white;
            font-size: 12px;
            font-weight: 800;
            text-decoration: none;
        }

        .review-choice a:hover {
            background: #c92f3b;
            color: white;
        }

        /* ORDER OVERVIEW */
        .order-overview {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin: 0 28px;
            padding: 18px 0;
            border-top: 1px solid #edf0f4;
        }

        .overview-label {
            display: block;
            margin-bottom: 5px;
            color: #64748b;
            font-size: 12px;
            font-weight: 600;
        }

        .overview-value {
            display: block;
            color: #111827;
            font-size: 14px;
            font-weight: 800;
        }

        .order-total {
            color: #111827;
            font-size: 25px;
            font-weight: 800;
        }

        /* ORDER DETAILS */
        .order-details {
            border-top: 1px solid #edf0f4;
        }

        .order-details summary {
            padding: 17px 28px;
            color: #e63946;
            font-size: 14px;
            font-weight: 800;
            cursor: pointer;
        }

        .order-details summary:hover {
            background: #fff8f8;
        }

        .order-details[open] > summary {
            border-bottom: 1px solid #edf0f4;
        }

        .details-content {
            padding: 15px 28px 24px;
        }

        .table-scroll {
            width: 100%;
            overflow-x: auto;
        }

        .items-table {
            width: 100%;
            min-width: 480px;
            border-collapse: collapse;
            font-size: 13px;
        }

        .items-table th,
        .items-table td {
            padding: 14px 13px;
            border-bottom: 1px solid #edf0f4;
            text-align: left;
        }

        .items-table th {
            color: #475569;
            background: #f8fafc;
            font-weight: 800;
        }

        .items-table td {
            color: #334155;
        }

        .order-product-name {
            color: #111827;
            font-size: 14px;
            font-weight: 800;
        }

        /* EMPTY STATE */
        .empty-state {
            padding: 54px 24px;
            background: white;
            border: 1px dashed #cbd5e1;
            border-radius: 15px;
            text-align: center;
        }

        .empty-state h2 {
            margin: 0 0 12px;
            color: #111827;
            font-size: 25px;
        }

        .empty-state p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.7;
        }

        .browse-btn {
            display: inline-block;
            margin-top: 18px;
            padding: 12px 20px;
            background: #e63946;
            color: white;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 800;
        }

        .browse-btn:hover {
            background: #c92f3b;
            color: white;
        }

        /* FOOTER */
        .orders-page footer.orders-footer {
            margin-top: auto;
            padding: 14px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px 20px;
            background: #111827;
            text-align: center;
        }

        .orders-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .orders-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* RESPONSIVE */
        @media (max-width: 850px) {
            .orders-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .orders-page .navbar nav {
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }
        }

        @media (max-width: 580px) {
            .orders-page main.orders-main {
                padding: 28px 15px 55px;
            }

            .order-count {
                width: 100%;
            }

            .order-top {
                padding: 20px;
            }

            .order-top-actions {
                width: 100%;
            }

            .review-picker-panel {
                left: 0;
                right: auto;
                width: min(340px, calc(100vw - 55px));
            }

            .order-overview {
                margin: 0 20px;
            }

            .order-details summary {
                padding: 16px 20px;
            }

            .details-content {
                padding: 10px 14px 20px;
            }
        }
    </style>
</head>

<body class="orders-page">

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
            <a href="/customer/cart">Cart</a>

            <a href="/customer/orders"
               aria-current="page">Orders</a>

            <a href="/customer/tutorial">Tutorial</a>
        </nav>

        <div class="nav-buttons">
            <a href="/customer/profile"
               class="login-btn">Account</a>

            <form action="/customer/logout"
                  method="post">
                <button type="submit"
                        class="login-btn">
                    Log Out
                </button>
            </form>
        </div>

    </header>

    <!-- MAIN -->
    <main class="orders-main">

        <!-- PAGE HEADING -->
        <section class="orders-heading">

            <div>
                <p class="orders-eyebrow">
                    POKEVERSE CUSTOMER
                </p>

                <h1>My Orders</h1>

                <p class="orders-description">
                    Track your Pokémon card purchases
                    and review your order history.
                </p>
            </div>

            <div class="order-count">
                <strong>${orders?size}</strong>
                <span>Total Orders</span>
            </div>

        </section>

        <#if !orders?has_content>

            <!-- EMPTY ORDERS -->
            <section class="empty-state">
                <h2>No purchases yet</h2>

                <p>
                    You haven't placed an order yet.
                    Explore the marketplace to start collecting.
                </p>

                <a href="/customer/search"
                   class="browse-btn">
                    Explore Cards
                </a>
            </section>

        <#else>

            <!-- ALL ORDERS -->
            <section class="orders-list">

                <#list orders as order>

                    <article class="order-card">

                        <!-- TOP: ORDER + REVIEW -->
                        <div class="order-top">

                            <div>
                                <p class="order-label">
                                    ORDER SUMMARY
                                </p>

                                <h2>
                                    Order #${order.id()?c}
                                </h2>

                                <p class="order-date">
                                    Placed on
                                    ${order.createdAt().getMonthValue()?string("00")}/${order.createdAt().getDayOfMonth()?string("00")}/${order.createdAt().getYear()?c}
                                </p>
                            </div>

                            <div class="order-top-actions">

                                <!-- STATUS -->
                                <span class="order-status">
                                    ${order.status()}
                                </span>

                                <!-- ONE REVIEW BUTTON PER ORDER -->
                                <#if order.items()?has_content>

                                    <details class="review-picker">

                                        <summary>
                                            <span class="review-star"
                                                  aria-hidden="true">★</span>
                                            Review
                                        </summary>

                                        <!-- REVIEW OPTIONS -->
                                        <div class="review-picker-panel">

                                            <p class="review-picker-title">
                                                Choose a card from this order
                                            </p>

                                            <#list order.items() as item>

                                                <div class="review-choice">

                                                    <span class="review-choice-name">
                                                        ${item.cardName()}
                                                    </span>

                                                    <a href="/customer/reviews/card/${item.cardListingId()?c}">
                                                        Open
                                                    </a>

                                                </div>

                                            </#list>

                                        </div>

                                    </details>

                                </#if>

                            </div>
                        </div>

                        <!-- ORDER TOTAL -->
                        <div class="order-overview">

                            <div>
                                <span class="overview-label">
                                    Purchased line items
                                </span>

                                <span class="overview-value">
                                    ${order.items()?size}
                                </span>
                            </div>

                            <div>
                                <span class="overview-label">
                                    Order total
                                </span>

                                <strong class="order-total">
                                    $${order.totalAmount()?string["0.00"]}
                                </strong>
                            </div>

                        </div>

                        <!-- DETAILS -->
                        <details class="order-details">

                            <summary>
                                View Order Details
                            </summary>

                            <div class="details-content">

                                <#if order.items()?has_content>

                                    <div class="table-scroll">
                                        <table class="items-table">

                                            <thead>
                                                <tr>
                                                    <th>Product</th>
                                                    <th>Quantity</th>
                                                    <th>Unit Price</th>
                                                    <th>Subtotal</th>
                                                </tr>
                                            </thead>

                                            <tbody>

                                                <#list order.items() as item>

                                                    <tr>
                                                        <td>
                                                            <span class="order-product-name">
                                                                ${item.cardName()}
                                                            </span>
                                                        </td>

                                                        <td>
                                                            ${item.quantity()?c}
                                                        </td>

                                                        <td>
                                                            $${item.unitPrice()?string["0.00"]}
                                                        </td>

                                                        <td>
                                                            $${item.subtotal()?string["0.00"]}
                                                        </td>
                                                    </tr>

                                                </#list>

                                            </tbody>
                                        </table>
                                    </div>

                                <#else>
                                    <p>No items found for this order.</p>
                                </#if>

                            </div>
                        </details>

                    </article>

                </#list>

            </section>

        </#if>

    </main>

    <!-- FOOTER -->
    <footer class="orders-footer">
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

</body>
</html>
