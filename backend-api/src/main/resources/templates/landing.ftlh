
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Welcome to PokeVerse</title>
    <link rel="icon" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
        }

        .landing-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 7%;
            background: white;
            border-bottom: 1px solid #e5e7eb;
        }

        .landing-logo img {
            width: 65px;
            height: auto;
        }

        .header-links {
            display: flex;
            gap: 18px;
            align-items: center;
        }

        .header-links a {
            color: #374151;
            font-size: 14px;
            font-weight: bold;
        }

        .header-links a:hover {
            color: #e63946;
        }

        .landing-main {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 55px 25px 60px;
            flex: 1;
            text-align: center;
        }

        .eyebrow {
            color: #e63946;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
            margin: 0 0 15px;
        }

        .landing-title {
            color: #111827;
            font-size: clamp(36px, 5vw, 56px);
            margin: 0 0 18px;
            line-height: 1.15;
        }

        .landing-description {
            max-width: 650px;
            margin: 0 auto 42px;
            color: #6b7280;
            font-size: 17px;
            line-height: 1.7;
        }

        .role-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 25px;
            text-align: left;
        }

        .role-option {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            padding: 36px;
            display: flex;
            flex-direction: column;
            box-shadow: 0 8px 25px rgba(0,0,0,0.04);
        }

        .role-option.customer {
            border-top: 4px solid #e63946;
        }

        .role-option.provider {
            border-top: 4px solid #f5b82e;
        }

        .role-icon {
            width: 65px;
            height: 65px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin-bottom: 22px;
        }

        .customer .role-icon {
            background: #fff1f2;
        }

        .provider .role-icon {
            background: #fff7db;
        }

        .role-label {
            color: #6b7280;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 1.5px;
        }

        .role-option h2 {
            color: #111827;
            font-size: 28px;
            margin: 12px 0;
        }

        .role-option p {
            color: #6b7280;
            font-size: 15px;
            line-height: 1.7;
        }

        .role-features {
            padding-left: 21px;
            margin: 15px 0 30px;
            color: #374151;
            line-height: 2;
            font-size: 15px;
        }

        .role-button {
            display: block;
            text-align: center;
            padding: 15px;
            border-radius: 10px;
            color: white;
            font-size: 15px;
            font-weight: bold;
            margin-top: auto;
            transition: background 0.2s;
        }

        .customer-button {
            background: #e63946;
        }

        .customer-button:hover {
            background: #c92f3b;
        }

        .provider-button {
            background: #111827;
        }

        .provider-button:hover {
            background: #293449;
        }

        .role-secondary {
            text-align: center;
            margin-top: 17px;
            color: #6b7280;
            font-size: 13px;
        }

        .role-secondary a {
            color: #d63240;
            font-weight: bold;
        }

        .landing-note {
            padding: 22px;
            margin: 32px auto 0;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 14px;
            max-width: 840px;
        }

        .landing-note strong {
            color: #111827;
        }

        .landing-note p {
            color: #6b7280;
            line-height: 1.6;
            font-size: 14px;
            margin: 8px 0 0;
        }

        /* COMPACT LANDING PAGE FOOTER */
        .landing-footer {
            margin-top: auto;
            padding: 14px 20px;
            min-height: 0;

            background: #111827;
            color: white;

            display: flex;
            flex-direction: row;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px 18px;
        }

        .landing-footer h3 {
            color: #ffca3a;
            font-size: 16px;
            margin: 0;
            line-height: 1.4;
        }

        .landing-footer p {
            color: #d1d5db;
            font-size: 12px;
            margin: 0;
            line-height: 1.4;
        }

        @media (max-width: 800px) {
            .role-grid {
                grid-template-columns: 1fr;
            }

            .landing-main {
                padding: 40px 20px 50px;
            }

            .role-option {
                padding: 28px;
            }
        }

        @media (max-width: 500px) {
            .landing-header {
                padding: 12px 4%;
            }

            .header-links {
                gap: 10px;
            }

            .header-links a {
                font-size: 12px;
            }

            .landing-footer {
                padding: 12px 16px;
                gap: 5px 12px;
            }
        }
    </style>
</head>

<body>

    <!-- HEADER -->
    <header class="landing-header">

        <a href="/" class="landing-logo">
            <img src="/images/PokeVerse-logo.png"
                 alt="PokeVerse Logo">
        </a>

        <div class="header-links">
            <a href="/customer/login">
                Customer Login
            </a>

            <a href="/register">
                Sign Up
            </a>
        </div>

    </header>

    <!-- MAIN -->
    <main class="landing-main">

        <p class="eyebrow">
            WELCOME TO POKEVERSE
        </p>

        <h1 class="landing-title">
            Buy. Sell. Collect.
        </h1>

        <p class="landing-description">
            Your Pokémon card marketplace.
            Discover cards as a customer or
            manage listings as a seller.
            Choose how you want to get started.
        </p>

        <!-- ROLE SELECTION -->
        <div class="role-grid">

            <!-- CUSTOMER -->
            <section class="role-option customer">

                <div class="role-icon" aria-hidden="true">
                    🛒
                </div>

                <span class="role-label">
                    FOR BUYERS
                </span>

                <h2>I'm a Customer</h2>

                <p>
                    Discover Pokémon cards and
                    build your collection.
                </p>

                <ul class="role-features">
                    <li>Browse and search Pokémon cards</li>
                    <li>Add cards to your shopping cart</li>
                    <li>Checkout and place orders</li>
                    <li>Track your purchase history</li>
                    <li>Manage your customer account</li>
                </ul>

                <a href="/customer"
                   class="role-button customer-button">
                    Shop Pokémon Cards
                </a>

                <div class="role-secondary">
                    New here?
                    <a href="/register">
                        Create a customer account
                    </a>
                </div>

            </section>

            <!-- PROVIDER -->
            <section class="role-option provider">

                <div class="role-icon" aria-hidden="true">
                    📦
                </div>

                <span class="role-label">
                    FOR SELLERS
                </span>

                <h2>I'm a Provider</h2>

                <p>
                    Manage your Pokémon card listings
                    through the existing Seller Center.
                </p>

                <ul class="role-features">
                    <li>Create a seller profile</li>
                    <li>Manage card listings</li>
                    <li>Update your shop information</li>
                    <li>View available inventory</li>
                    <li>Access existing seller profiles</li>
                </ul>

                    <a href="/seller/login"
                    class="role-button provider-button">
                        Open Seller Center
                    </a>

                <div class="role-secondary">
                    New seller?
                    <a href="/seller/profile/new">
                        Create a seller profile
                    </a>
                </div>

            </section>

        </div>

        <!-- INFO -->
        <div class="landing-note">
            <strong>One Marketplace. Two Experiences.</strong>

            <p>
                Customers purchase cards listed by providers.
                Both sides connect through the same PokeVerse
                application and database.
            </p>
        </div>

    </main>

    <!-- SMALL FOOTER -->
    <footer class="landing-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

</body>
</html>
