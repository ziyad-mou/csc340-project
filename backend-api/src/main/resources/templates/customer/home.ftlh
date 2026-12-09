
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Home | PokeVerse</title>

    <link rel="icon"
          type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.customer-home-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f7f8fc;
        }

        /* MATCHING CUSTOMER NAVIGATION */
        .customer-home-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .customer-home-page .logo img {
            height: 52px;
            width: auto;
        }

        .customer-home-page .navbar nav {
            gap: 26px;
        }

        .customer-home-page .navbar nav a {
            font-size: 15px;
        }

        .customer-home-page .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .customer-home-page .nav-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .customer-home-page .nav-buttons form {
            margin: 0;
        }

        .customer-home-page .login-btn,
        .customer-home-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
        }

        /* MAIN HOME PAGE */
        .customer-home-page main.home-page {
            width: 100%;
            max-width: none;
            padding: 0;
            margin: 0;
            flex: 1;
            text-align: left;
        }

        /* HERO SECTION */
        .home-hero {
            background: linear-gradient(
                125deg,
                #111827 0%,
                #202a42 100%
            );
            color: white;
            padding: 85px 8%;
        }

        .hero-inner {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1.3fr 0.7fr;
            align-items: center;
            gap: 60px;
        }

        .hero-eyebrow {
            color: #ffca3a;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
            margin: 0 0 22px;
        }

        .home-hero h1 {
            color: white;
            font-size: clamp(38px, 5vw, 64px);
            line-height: 1.1;
            margin: 0 0 24px;
            letter-spacing: -1.5px;
        }

        .hero-description {
            max-width: 570px;
            color: #cbd5e1;
            font-size: 18px;
            line-height: 1.8;
            margin: 0 0 34px;
        }

        /* HERO BUTTONS */
        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .primary-btn,
        .secondary-btn {
            display: inline-block;
            padding: 16px 27px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            transition:
                background 0.2s ease,
                transform 0.2s ease;
        }

        .primary-btn {
            background: #e63946;
            color: white;
        }

        .primary-btn:hover {
            background: #c92f3b;
            color: white;
            transform: translateY(-2px);
        }

        .secondary-btn {
            background: white;
            color: #111827;
        }

        .secondary-btn:hover {
            background: #e5e7eb;
            color: #111827;
        }

        /* HERO IMAGE */
        .hero-visual {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .hero-image-card {
            width: min(100%, 330px);
            background: rgba(255, 255, 255, 0.07);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 24px;
            padding: 35px;
            text-align: center;
            box-shadow:
                0 20px 55px rgba(0,0,0,0.25);
        }

        .hero-image-card img {
            display: block;
            max-width: 100%;
            max-height: 310px;
            margin: 0 auto;
            object-fit: contain;
            filter:
                drop-shadow(0 12px 22px rgba(0,0,0,0.3));
        }

        .hero-image-card p {
            color: #ffca3a;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 1px;
            margin: 20px 0 0;
        }

        /* FEATURES SECTION */
        .home-section {
            max-width: 1200px;
            margin: 0 auto;
            padding: 75px 28px;
        }

        .section-heading {
            text-align: center;
            margin-bottom: 40px;
        }

        .section-heading .eyebrow {
            color: #e63946;
            letter-spacing: 2px;
            font-weight: 800;
            font-size: 13px;
            margin: 0 0 10px;
        }

        .section-heading h2 {
            color: #111827;
            font-size: clamp(28px, 3vw, 38px);
            margin: 0 0 14px;
        }

        .section-heading .description {
            color: #6b7280;
            font-size: 16px;
            line-height: 1.7;
            margin: 0;
        }

        /* FEATURE CARDS */
        .feature-grid {
            display: grid;
            grid-template-columns:
                repeat(3, minmax(0, 1fr));
            gap: 24px;
        }

        .feature-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            padding: 35px 28px;
            box-shadow:
                0 8px 25px rgba(0,0,0,0.04);
            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }

        .feature-card:hover {
            transform: translateY(-4px);
            box-shadow:
                0 14px 30px rgba(0,0,0,0.07);
        }

        .feature-icon {
            width: 62px;
            height: 62px;
            border-radius: 16px;
            background: #fff1f2;
            color: #e63946;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin-bottom: 24px;
        }

        .feature-card h3 {
            color: #111827;
            font-size: 21px;
            margin: 0 0 14px;
        }

        .feature-card p {
            color: #6b7280;
            font-size: 15px;
            line-height: 1.8;
            margin: 0 0 22px;
        }

        .feature-card a {
            color: #e63946;
            font-weight: bold;
            font-size: 15px;
        }

        .feature-card a:hover {
            text-decoration: underline;
        }

        /* BOTTOM CALL TO ACTION */
        .home-cta {
            padding: 0 28px 80px;
        }

        .cta-card {
            max-width: 1144px;
            margin: 0 auto;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            padding: 48px 32px;
            text-align: center;
        }

        .cta-card h2 {
            color: #111827;
            font-size: 30px;
            margin: 0 0 15px;
        }

        .cta-card p {
            color: #6b7280;
            line-height: 1.7;
            font-size: 16px;
            margin: 0 0 25px;
        }

        /* MATCHING COMPACT FOOTER */
        .customer-home-page footer.home-footer {
            margin-top: auto;
            min-height: 0;
            padding: 14px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            gap: 8px 20px;
            background: #111827;
            text-align: center;
        }

        .home-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .home-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* TABLET */
        @media (max-width: 850px) {
            .customer-home-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .customer-home-page .navbar nav {
                display: flex;
                justify-content: center;
                flex-wrap: wrap;
                gap: 16px;
            }

            .hero-inner {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 35px;
            }

            .hero-description {
                margin-left: auto;
                margin-right: auto;
            }

            .hero-actions {
                justify-content: center;
            }

            .home-hero {
                padding: 65px 24px;
            }

            .feature-grid {
                grid-template-columns: 1fr;
            }
        }

        /* MOBILE */
        @media (max-width: 520px) {
            .customer-home-page .navbar {
                padding: 12px 15px;
            }

            .customer-home-page .navbar nav {
                gap: 12px;
            }

            .home-hero h1 {
                font-size: 36px;
            }

            .hero-actions {
                flex-direction: column;
            }

            .primary-btn,
            .secondary-btn {
                width: 100%;
                text-align: center;
            }

            .home-section {
                padding: 55px 18px;
            }

            .home-cta {
                padding: 0 18px 55px;
            }

            .cta-card {
                padding: 32px 20px;
            }
        }
    </style>
</head>

<body class="customer-home-page">

    <!-- NAVIGATION -->
    <header class="navbar">

        <!-- LOGO -->
        <a href="/customer" class="logo">
            <img
                src="/images/PokeVerse-logo.png"
                alt="PokeVerse Logo">
        </a>

        <!-- CUSTOMER NAVIGATION LINKS -->
        <nav>

            <a href="/customer"
               aria-current="page">
                Home
            </a>

            <a href="/customer/search">
                Shop Cards
            </a>

            <a href="/customer/cart">
                Cart
            </a>

            <a href="/customer/orders">
                Orders
            </a>

            <a href="/customer/tutorial">
                Tutorial
            </a>

        </nav>

        <!-- CUSTOMER ACCOUNT BUTTONS -->
        <div class="nav-buttons">

            <#if loggedIn?? && loggedIn>

                <a href="/customer/profile"
                   class="login-btn">
                    Account
                </a>

                <form action="/customer/logout"
                      method="post">

                    <button
                        class="login-btn"
                        type="submit">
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

    <!-- HOME PAGE -->
    <main class="home-page">

        <!-- HERO SECTION -->
        <section class="home-hero">

            <div class="hero-inner">

                <!-- HERO TEXT -->
                <div>

                    <p class="hero-eyebrow">
                        WELCOME TO POKEVERSE
                    </p>

                    <h1>
                        Your Next Pokémon
                        Card Awaits.
                    </h1>

                    <p class="hero-description">
                        Explore Pokémon cards, discover
                        new additions to your collection,
                        and manage your purchases in one place.
                    </p>

                    <!-- HERO BUTTONS -->
                    <div class="hero-actions">

                        <a href="/customer/search"
                           class="primary-btn">
                            Explore Cards
                        </a>

                        <#if loggedIn?? && loggedIn>

                            <a href="/customer/orders"
                               class="secondary-btn">
                                My Orders
                            </a>

                        <#else>

                            <a href="/register"
                               class="secondary-btn">
                                Create Account
                            </a>

                        </#if>

                    </div>

                </div>

                <!-- HERO IMAGE -->
                <div class="hero-visual">

                    <div class="hero-image-card">

                        <img
                            src="/images/pikachu-v.png"
                            alt="Featured Pokémon card">

                        <p>
                            DISCOVER YOUR NEXT FAVORITE
                        </p>

                    </div>

                </div>

            </div>

        </section>

        <!-- FEATURES SECTION -->
        <section class="home-section">

            <div class="section-heading">

                <p class="eyebrow">
                    EXPLORE POKEVERSE
                </p>

                <h2>
                    Everything You Need to Collect
                </h2>

                <p class="description">
                    Browse cards, manage your cart,
                    and keep track of previous purchases.
                </p>

            </div>

            <!-- FEATURE CARDS -->
            <div class="feature-grid">

                <!-- SHOP CARDS FEATURE -->
                <article class="feature-card">

                    <div class="feature-icon"
                         aria-hidden="true">
                        &#128269;
                    </div>

                    <h3>Find Pokémon Cards</h3>

                    <p>
                        Search available Pokémon cards
                        and explore listings in the marketplace.
                    </p>

                    <a href="/customer/search">
                        Browse Cards →
                    </a>

                </article>

                <!-- CART FEATURE -->
                <article class="feature-card">

                    <div class="feature-icon"
                         aria-hidden="true">
                        &#128722;
                    </div>

                    <h3>Manage Your Cart</h3>

                    <p>
                        Add cards to your cart,
                        update quantities, and review
                        items before checkout.
                    </p>

                    <a href="/customer/cart">
                        View Cart →
                    </a>

                </article>

                <!-- ORDERS FEATURE -->
                <article class="feature-card">

                    <div class="feature-icon"
                         aria-hidden="true">
                        &#128230;
                    </div>

                    <h3>Track Your Orders</h3>

                    <p>
                        Review previous purchases,
                        view order details, and
                        check your order history.
                    </p>

                    <a href="/customer/orders">
                        Purchase History →
                    </a>

                </article>

            </div>

        </section>

        <!-- CALL TO ACTION -->
        <section class="home-cta">

            <div class="cta-card">

                <h2>
                    Ready to Build Your Collection?
                </h2>

                <p>
                    Find your next favorite Pokémon card
                    in the PokeVerse marketplace.
                </p>

                <a href="/customer/search"
                   class="primary-btn">
                    Start Shopping
                </a>

            </div>

        </section>

    </main>

    <!-- COMPACT FOOTER -->
    <footer class="home-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

</body>
</html>
