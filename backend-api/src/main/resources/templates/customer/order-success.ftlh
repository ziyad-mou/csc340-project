<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Order Placed | PokeVerse</title>

    <link rel="icon" type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f5f7fb;
        }

        .success-page {
            width: 100%;
            max-width: 920px;
            margin: 0 auto;
            padding: 65px 24px 90px;
            flex: 1;
        }

        .success-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 22px;
            padding: 55px 45px;
            text-align: center;
            box-shadow: 0 12px 35px rgba(0,0,0,0.05);
        }

        .success-icon {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: #dcfce7;
            color: #15803d;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 28px;
        }

        .eyebrow {
            color: #15803d;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        .success-card h1 {
            font-size: clamp(32px, 4vw, 44px);
            color: #111827;
            margin: 0 0 17px;
            line-height: 1.2;
        }

        .success-description {
            color: #6b7280;
            font-size: 17px;
            line-height: 1.8;
            max-width: 560px;
            margin: 0 auto 35px;
        }

        .order-details {
            background: #f8fafc;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            padding: 24px;
            margin: 0 auto 30px;
            max-width: 560px;
        }

        .order-detail {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 13px 0;
            border-bottom: 1px solid #e5e7eb;
            font-size: 15px;
            text-align: left;
        }

        .order-detail:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #64748b;
        }

        .detail-value {
            color: #111827;
            font-weight: 800;
            text-align: right;
        }

        .total-value {
            color: #e63946;
            font-size: 23px;
        }

        .status-badge {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 30px;
            background: #dcfce7;
            color: #166534;
            font-size: 13px;
            font-weight: bold;
        }

        .success-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 28px;
        }

        .primary-btn,
        .secondary-btn {
            display: inline-block;
            padding: 15px 27px;
            border-radius: 10px;
            font-size: 15px;
            font-weight: bold;
            text-decoration: none;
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

        .success-note {
            color: #6b7280;
            font-size: 13px;
            line-height: 1.7;
            margin: 28px 0 0;
        }

        .nav-buttons form {
            margin: 0;
        }

        footer {
            margin-top: auto;
        }

        @media (max-width: 600px) {
            .success-page {
                padding: 35px 16px 65px;
            }

            .success-card {
                padding: 40px 22px;
            }

            .success-actions {
                flex-direction: column;
            }

            .primary-btn,
            .secondary-btn {
                width: 100%;
                text-align: center;
            }

            .order-detail {
                font-size: 14px;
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

    <!-- ORDER CONFIRMATION -->
    <main class="success-page">

        <section class="success-card">

            <!-- SUCCESS ICON -->
            <div class="success-icon" aria-hidden="true">

                <svg width="56"
                     height="56"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="2.5"
                     stroke-linecap="round"
                     stroke-linejoin="round">

                    <path d="M20 6L9 17l-5-5"/>

                </svg>

            </div>

            <p class="eyebrow">
                ORDER CONFIRMED
            </p>

            <h1>Your order has been placed!</h1>

            <p class="success-description">
                Thank you for shopping with PokeVerse!

                Your Pokémon card order was successfully
                created and saved.

                You can review it anytime in
                your Purchase History.
            </p>

            <!-- ORDER DETAILS -->
            <div class="order-details">

                <div class="order-detail">
                    <span class="detail-label">
                        Order Number
                    </span>

                    <span class="detail-value">
                        #${order.id()?c}
                    </span>
                </div>

                <div class="order-detail">
                    <span class="detail-label">
                        Items Purchased
                    </span>

                    <span class="detail-value">
                        ${order.items()?size}
                    </span>
                </div>

                <div class="order-detail">
                    <span class="detail-label">
                        Order Status
                    </span>

                    <span class="status-badge">
                        ${order.status()}
                    </span>
                </div>

                <div class="order-detail">
                    <span class="detail-label">
                        Order Total
                    </span>

                    <span class="detail-value total-value">
                        $${order.totalAmount()?string["0.00"]}
                    </span>
                </div>

            </div>

            <!-- ACTION BUTTONS -->
            <div class="success-actions">

                <a href="/customer/search"
                   class="primary-btn">

                    Continue Shopping

                </a>

                <a href="/customer/orders"
                   class="secondary-btn">

                    View Purchase History

                </a>

            </div>


        </section>

    </main>

    <!-- FOOTER -->
    <footer>
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

</body>
</html>
