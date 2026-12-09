
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | PokeVerse</title>

    <link rel="icon" type="image/png" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f7f8fc;
        }

        .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .nav-buttons form {
            margin: 0;
        }

        .nav-buttons button {
            cursor: pointer;
        }

        .history-page {
            width: 100%;
            max-width: 1100px;
            margin: 0 auto;
            padding: 65px 28px 90px;
            flex: 1;
            text-align: left;
        }

        .history-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 24px;
            margin-bottom: 38px;
        }

        .eyebrow {
            color: #e63946;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        .history-heading h1 {
            font-size: clamp(34px, 4vw, 46px);
            margin: 0 0 12px;
            color: #111827;
        }

        .history-description {
            font-size: 17px;
            color: #6b7280;
            line-height: 1.6;
            margin: 0;
        }

        .order-count {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 14px;
            padding: 18px 32px;
            text-align: center;
            min-width: 145px;
        }

        .order-count strong {
            display: block;
            font-size: 32px;
            color: #111827;
        }

        .order-count span {
            display: block;
            font-size: 13px;
            color: #6b7280;
        }

        .empty-state {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.04);
            padding: 75px 25px;
            text-align: center;
        }

        .empty-icon {
            width: 92px;
            height: 92px;
            background: #fff1f2;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            color: #e63946;
        }

        .empty-state h2 {
            color: #111827;
            font-size: 27px;
            margin: 0 0 14px;
        }

        .empty-state p {
            max-width: 430px;
            margin: 0 auto;
            color: #6b7280;
            line-height: 1.8;
            font-size: 16px;
        }

        .empty-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 30px;
        }

        .primary-btn,
        .secondary-btn {
            display: inline-block;
            padding: 14px 26px;
            border-radius: 9px;
            font-size: 15px;
            font-weight: bold;
            transition: 0.2s;
        }

        .primary-btn {
            background: #e63946;
            color: white;
        }

        .primary-btn:hover {
            background: #c92f3b;
        }

        .secondary-btn {
            background: white;
            color: #374151;
            border: 1px solid #d1d5db;
        }

        .secondary-btn:hover {
            background: #f3f4f6;
        }

        .order-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            padding: 28px;
            margin-bottom: 22px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.04);
        }

        .order-top,
        .order-bottom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }

        .order-top h2 {
            font-size: 23px;
            color: #111827;
            margin: 0 0 8px;
        }

        .order-date {
            color: #6b7280;
            font-size: 14px;
            margin: 0;
        }

        .status {
            padding: 8px 16px;
            border-radius: 30px;
            background: #f3f4f6;
            color: #374151;
            font-size: 13px;
            font-weight: bold;
        }

        .order-bottom {
            border-top: 1px solid #e5e7eb;
            padding-top: 22px;
            margin-top: 22px;
        }

        .order-total {
            color: #111827;
            font-size: 24px;
            font-weight: bold;
        }

        .order-details {
            margin-top: 20px;
        }

        .order-details summary {
            cursor: pointer;
            color: #e63946;
            font-weight: bold;
        }

        .table-scroll {
            overflow-x: auto;
            margin-top: 16px;
        }

        .items-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 520px;
            font-size: 14px;
        }

        .items-table th,
        .items-table td {
            padding: 14px;
            border-bottom: 1px solid #e5e7eb;
            text-align: left;
        }

        .items-table th {
            background: #f9fafb;
            color: #374151;
        }

        footer {
            margin-top: auto;
        }

        @media (max-width: 800px) {
            .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .navbar nav {
                display: flex;
                justify-content: center;
                flex-wrap: wrap;
                gap: 16px;
                width: 100%;
            }

            .nav-buttons {
                display: flex;
            }

            .history-page {
                padding: 45px 20px 70px;
            }

            .history-heading {
                align-items: flex-start;
            }
        }

        @media (max-width: 540px) {
            .history-heading {
                flex-direction: column;
            }

            .order-count {
                width: 100%;
            }

            .empty-state {
                padding: 55px 18px;
            }

            .primary-btn,
            .secondary-btn {
                width: 100%;
                text-align: center;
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
            <a href="/customer">Home</a>
            <a href="/customer/search">Shop Cards</a>
            <a href="/customer/cart">Cart</a>
            <a href="/customer/orders" aria-current="page">
                Orders
            </a>
            <a href="/customer/tutorial">Tutorial</a>
        </nav>

        <div class="nav-buttons">
            <a href="/customer/profile" class="login-btn">
                Account
            </a>

            <form action="/customer/logout" method="post">
                <button type="submit" class="login-btn">
                    Log Out
                </button>
            </form>
        </div>
    </header>

    <!-- MAIN CONTENT -->
    <main class="history-page">

        <div class="history-heading">
            <div>
                <p class="eyebrow">POKEVERSE CUSTOMER</p>

                <h1>My Orders</h1>

                <p class="history-description">
                    Track your Pokémon card purchases
                    and review your order history.
                </p>
            </div>

            <div class="order-count">
                <strong>${orders?size}</strong>
                <span>
                    <#if orders?size == 1>
                        Total Order
                    <#else>
                        Total Orders
                    </#if>
                </span>
            </div>
        </div>

        <!-- EMPTY HISTORY -->
        <#if !orders?has_content>

            <section class="empty-state">

                <div class="empty-icon" aria-hidden="true">
                    <svg width="42" height="42"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.8"
                         stroke-linecap="round"
                         stroke-linejoin="round">
                        <path d="M5 8h14l1 13H4L5 8Z"/>
                        <path d="M9 9V6a3 3 0 0 1 6 0v3"/>
                    </svg>
                </div>

                <h2>No purchases yet</h2>

                <p>
                    You haven't placed an order yet.
                    Discover Pokémon cards in the marketplace
                    and start building your collection.
                </p>

                <div class="empty-actions">
                    <a href="/customer/search"
                       class="primary-btn">
                        Explore Cards
                    </a>

                    <a href="/customer/profile"
                       class="secondary-btn">
                        My Account
                    </a>
                </div>

            </section>

        <#else>

            <!-- CUSTOMER ORDERS -->
            <#list orders as order>

                <article class="order-card">

                    <div class="order-top">
                        <div>
                            <h2>Order #${order.id()?c}</h2>

                            <p class="order-date">
                                Placed on
                                ${order.createdAt().getMonthValue()?string("00")}/${order.createdAt().getDayOfMonth()?string("00")}/${order.createdAt().getYear()?c}
                            </p>
                        </div>

                        <span class="status">
                            ${order.status()}
                        </span>
                    </div>

                    <div class="order-bottom">
                        <div>
                            <strong>Purchased Items:</strong>
                            ${order.items()?size}
                        </div>

                        <div class="order-total">
                            $${order.totalAmount()?string["0.00"]}
                        </div>
                    </div>

                    <details class="order-details">
                        <summary>View Order Details</summary>

                        <#if order.items()?has_content>
                            <div class="table-scroll">
                                <table class="items-table">
                                    <thead>
                                        <tr>
                                            <th>Card Listing ID</th>
                                            <th>Quantity</th>
                                            <th>Unit Price</th>
                                            <th>Subtotal</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <#list order.items() as item>
                                            <tr>
                                                <td>
                                                    #${item.cardListingId()?c}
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
                    </details>

                </article>

            </#list>

        </#if>

    </main>

    <!-- FOOTER -->
    <footer>
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

</body>
</html>
