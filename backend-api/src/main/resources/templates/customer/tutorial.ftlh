<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Beginner Tutorial | PokeVerse</title>

    <link rel="icon" type="image/png"
          href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        body.tutorial-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
            color: #111827;
        }

        /* NAVIGATION */
        .tutorial-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .tutorial-page .logo img {
            height: 52px;
            width: auto;
        }

        .tutorial-page .navbar nav {
            gap: 26px;
        }

        .tutorial-page .navbar nav a {
            font-size: 15px;
        }

        .tutorial-page .navbar nav a[aria-current="page"] {
            color: #e63946;
        }

        .tutorial-page .nav-buttons {
            gap: 10px;
        }

        .tutorial-page .nav-buttons form {
            margin: 0;
        }

        .tutorial-page .login-btn,
        .tutorial-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            cursor: pointer;
        }

        /* MAIN CONTENT */
        .tutorial-page main.tutorial-main {
            width: 100%;
            max-width: 1220px;
            margin: 0 auto;
            padding: 45px 28px 75px;
            flex: 1;
            text-align: left;
        }

        /* HERO */
        .tutorial-hero {
            margin-bottom: 35px;
        }

        .tutorial-eyebrow {
            color: #e63946;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1.8px;
            margin: 0 0 12px;
        }

        .tutorial-hero h1 {
            color: #111827;
            font-size: clamp(32px, 4vw, 45px);
            line-height: 1.2;
            margin: 0 0 15px;
            letter-spacing: -1px;
        }

        .tutorial-description {
            color: #64748b;
            font-size: 16px;
            line-height: 1.7;
            max-width: 730px;
            margin: 0;
        }

        /* INTRO PANEL */
        .intro-panel {
            display: flex;
            align-items: center;
            gap: 25px;
            padding: 26px 30px;
            margin-bottom: 35px;
            background: #172238;
            color: white;
            border-radius: 16px;
        }

        .intro-icon {
            width: 64px;
            height: 64px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            border-radius: 15px;
            background: rgba(255,255,255,0.1);
            font-size: 30px;
        }

        .intro-panel h2 {
            color: white;
            font-size: 21px;
            margin: 0 0 9px;
        }

        .intro-panel p {
            color: #cbd5e1;
            font-size: 14px;
            line-height: 1.7;
            margin: 0;
        }

        /* SECTION TITLE */
        .section-heading {
            text-align: left;
            margin-bottom: 22px;
        }

        .section-heading h2 {
            color: #111827;
            font-size: 25px;
            margin: 0 0 8px;
        }

        .section-heading p {
            color: #64748b;
            font-size: 14px;
            margin: 0;
            letter-spacing: normal;
            font-weight: normal;
        }

        /* TUTORIAL GRID */
        .tutorial-grid {
            display: grid;
            grid-template-columns:
                repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        /* TUTORIAL CARDS */
        .tutorial-card {
            display: flex;
            gap: 20px;
            padding: 27px;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            box-shadow:
                0 5px 18px rgba(15,23,42,0.04);
            transition:
                transform 0.2s,
                box-shadow 0.2s;
        }

        .tutorial-card:hover {
            transform: translateY(-3px);
            box-shadow:
                0 12px 28px rgba(15,23,42,0.08);
        }

        .step-number {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-shrink: 0;
            width: 47px;
            height: 47px;
            border-radius: 12px;
            background: #fff1f2;
            color: #e63946;
            font-size: 18px;
            font-weight: 800;
        }

        .tutorial-card h3 {
            color: #111827;
            font-size: 19px;
            margin: 2px 0 12px;
            line-height: 1.3;
        }

        .tutorial-card p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.8;
            margin: 0 0 12px;
        }

        .tutorial-card p:last-child {
            margin-bottom: 0;
        }

        .tip {
            padding: 13px 15px;
            margin-top: 15px;
            background: #f8fafc;
            border-left: 3px solid #e63946;
            border-radius: 7px;
            color: #475569;
            font-size: 13px;
            line-height: 1.7;
        }

        .tip strong {
            color: #111827;
        }

        .tutorial-link {
            display: inline-block;
            margin-top: 15px;
            color: #e63946;
            font-size: 14px;
            font-weight: 800;
        }

        .tutorial-link:hover {
            text-decoration: underline;
        }

        /* CALL TO ACTION */
        .tutorial-cta {
            margin-top: 40px;
            padding: 38px 28px;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            text-align: center;
        }

        .tutorial-cta h2 {
            color: #111827;
            font-size: 27px;
            margin: 0 0 13px;
        }

        .tutorial-cta p {
            color: #64748b;
            font-size: 15px;
            line-height: 1.7;
            margin: 0 0 22px;
        }

        .shop-btn {
            display: inline-block;
            padding: 14px 25px;
            border-radius: 9px;
            background: #e63946;
            color: white;
            font-size: 14px;
            font-weight: 800;
        }

        .shop-btn:hover {
            background: #c92f3b;
            color: white;
        }

        /* COMPACT FOOTER */
        .tutorial-page footer.tutorial-footer {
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

        .tutorial-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .tutorial-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* RESPONSIVE */
        @media (max-width: 850px) {
            .tutorial-grid {
                grid-template-columns: 1fr;
            }

            .tutorial-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .tutorial-page .navbar nav {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }
        }

        @media (max-width: 580px) {
            .tutorial-page main.tutorial-main {
                padding: 30px 15px 55px;
            }

            .tutorial-hero h1 {
                font-size: 31px;
            }

            .intro-panel {
                flex-direction: column;
                align-items: flex-start;
                padding: 24px;
            }

            .tutorial-card {
                padding: 21px;
                gap: 15px;
            }

            .step-number {
                width: 39px;
                height: 39px;
                font-size: 15px;
            }

            .tutorial-card h3 {
                font-size: 17px;
            }

            .tutorial-cta {
                padding: 30px 20px;
            }
        }
    </style>
</head>

<body class="tutorial-page">

    <!-- NAVIGATION -->
    <header class="navbar">

        <a href="/customer" class="logo">
            <img
                src="/images/PokeVerse-logo.png"
                alt="PokeVerse Logo">
        </a>

        <nav>
            <a href="/customer">Home</a>

            <a href="/customer/search">
                Shop Cards
            </a>

            <a href="/customer/cart">
                Cart
            </a>

            <a href="/customer/orders">
                Orders
            </a>

            <a href="/customer/tutorial"
               aria-current="page">
                Tutorial
            </a>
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

    <!-- MAIN -->
    <main class="tutorial-main">

        <!-- HERO -->
        <section class="tutorial-hero">

            <p class="tutorial-eyebrow">
                POKEVERSE BEGINNER GUIDE
            </p>

            <h1>Pokémon Card Collecting 101</h1>

            <p class="tutorial-description">
                New to Pokémon cards?
                Learn how to understand cards,
                recognize rarity, check condition,
                and make your first purchase.
            </p>

        </section>

        <!-- INTRO -->
        <section class="intro-panel">

            <div class="intro-icon" aria-hidden="true">
                📚
            </div>

            <div>
                <h2>Start Your Collecting Journey</h2>

                <p>
                    This beginner-friendly guide walks
                    you through six essential steps.
                    No collecting experience is required.
                </p>
            </div>

        </section>

        <!-- GUIDE HEADING -->
        <div class="section-heading">
            <h2>The Beginner's Guide</h2>

            <p>
                Six steps to understanding and
                collecting Pokémon cards.
            </p>
        </div>

        <!-- TUTORIAL STEPS -->
        <section class="tutorial-grid">

            <!-- STEP 1 -->
            <article class="tutorial-card">

                <span class="step-number">01</span>

                <div>
                    <h3>Understanding Pokémon Cards</h3>

                    <p>
                        Pokémon cards feature different
                        Pokémon, artwork, attacks,
                        abilities, and rarity levels.
                        Cards are released in different
                        sets and collections.
                    </p>

                    <div class="tip">
                        <strong>Beginner Tip:</strong>
                        Start by collecting Pokémon
                        you enjoy instead of focusing
                        only on expensive cards.
                    </div>
                </div>

            </article>

            <!-- STEP 2 -->
            <article class="tutorial-card">

                <span class="step-number">02</span>

                <div>
                    <h3>Learn Card Rarity</h3>

                    <p>
                        Some Pokémon cards are more
                        common than others. Rarity
                        symbols and special artwork
                        can help you identify different
                        card variations.
                    </p>

                    <p>
                        A rare card is not automatically
                        valuable. Demand, condition,
                        and the specific printing also
                        influence its price.
                    </p>
                </div>

            </article>

            <!-- STEP 3 -->
            <article class="tutorial-card">

                <span class="step-number">03</span>

                <div>
                    <h3>Check Card Condition</h3>

                    <p>
                        A card's condition describes
                        its physical quality.
                        Check for scratches, edge wear,
                        bends, and other damage.
                    </p>

                    <div class="tip">
                        <strong>Common descriptions:</strong>
                        Near Mint, Lightly Played,
                        Moderately Played, and Damaged.
                    </div>
                </div>

            </article>

            <!-- STEP 4 -->
            <article class="tutorial-card">

                <span class="step-number">04</span>

                <div>
                    <h3>Search for Cards</h3>

                    <p>
                        Visit the PokeVerse Shop Cards
                        page to browse available
                        listings from providers.
                    </p>

                    <p>
                        Search by name, compare prices,
                        use available filters, and
                        check stock before adding
                        a product to your cart.
                    </p>

                    <a href="/customer/search"
                       class="tutorial-link">
                        Browse Pokémon Cards →
                    </a>
                </div>

            </article>

            <!-- STEP 5 -->
            <article class="tutorial-card">

                <span class="step-number">05</span>

                <div>
                    <h3>Add Cards to Your Cart</h3>

                    <p>
                        When you find a card you like,
                        click Add to Cart.
                        You can continue shopping
                        and add more cards.
                    </p>

                    <p>
                        Open your Cart to review
                        the items, adjust quantities,
                        or remove products.
                    </p>

                    <a href="/customer/cart"
                       class="tutorial-link">
                        View Your Cart →
                    </a>
                </div>

            </article>

            <!-- STEP 6 -->
            <article class="tutorial-card">

                <span class="step-number">06</span>

                <div>
                    <h3>Build Your Collection</h3>

                    <p>
                        Before placing an order,
                        review the products, quantities,
                        prices, and shipping address.
                    </p>

                    <p>
                        After checkout, you can view
                        the order in Purchase History.
                        Protect physical cards with
                        sleeves and appropriate storage.
                    </p>

                    <div class="tip">
                        <strong>PokeVerse Note:</strong>
                        Checkout is a demonstration.
                        No real payment is collected.
                    </div>
                </div>

            </article>

        </section>

        <!-- CALL TO ACTION -->
        <section class="tutorial-cta">

            <h2>Ready to Start Collecting?</h2>

            <p>
                Now that you know the basics,
                explore the PokeVerse marketplace
                and find your next Pokémon card.
            </p>

            <a href="/customer/search"
               class="shop-btn">
                Explore Pokémon Cards
            </a>

        </section>

    </main>

    <!-- FOOTER -->
    <footer class="tutorial-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

</body>
</html>
