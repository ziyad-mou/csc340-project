
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Customer Reviews | PokeVerse</title>

    <link rel="icon"
          type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.review-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
            color: #111827;
        }

        /* CUSTOMER NAVIGATION */
        .review-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .review-page .logo img {
            height: 52px;
            width: auto;
        }

        .review-page .navbar nav {
            gap: 26px;
        }

        .review-page .navbar nav a {
            font-size: 15px;
        }

        .review-page .nav-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .review-page .nav-buttons form {
            margin: 0;
        }

        .review-page .login-btn,
        .review-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
        }

        /* MAIN CONTENT */
        .review-page main.review-main {
            flex: 1;
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 42px 28px 75px;
            text-align: left;
        }

        /* PAGE HEADING */
        .review-eyebrow {
            color: #e63946;
            font-size: 12px;
            letter-spacing: 1.8px;
            font-weight: 800;
            margin: 0 0 10px;
        }

        .review-main h1 {
            font-size: clamp(30px, 3vw, 40px);
            line-height: 1.2;
            color: #111827;
            margin: 0 0 10px;
        }

        .review-intro {
            color: #64748b;
            font-size: 15px;
            line-height: 1.7;
            margin: 0 0 27px;
        }

        .review-breadcrumb {
            margin-bottom: 19px;
        }

        .review-breadcrumb a {
            color: #e63946;
            font-size: 13px;
            font-weight: 800;
        }

        .review-breadcrumb a:hover {
            text-decoration: underline;
        }

        /* MAIN REVIEW LAYOUT */
        .review-layout {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 340px;
            align-items: start;
            gap: 25px;
        }

        /* SHARED WHITE PANELS */
        .review-card,
        .review-product {
            padding: 25px;
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            background: white;
            box-shadow:
                0 5px 18px rgba(15, 23, 42, 0.04);
        }

        /* PRODUCT INFORMATION */
        .review-product {
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .review-product-image {
            width: 90px;
            height: 108px;
            flex-shrink: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f8fafc;
            border-radius: 10px;
            padding: 10px;
        }

        .review-product-image img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }

        .review-product h2 {
            font-size: 19px;
            line-height: 1.4;
            margin: 0 0 7px;
            color: #111827;
            overflow-wrap: anywhere;
        }

        .review-product p {
            font-size: 13px;
            color: #64748b;
            margin: 0;
        }

        /* REVIEWS HEADER */
        .section-head {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            margin: 0 0 16px;
        }

        .section-head h2 {
            font-size: 22px;
            margin: 0;
            color: #111827;
        }

        .review-count {
            background: #e9edf4;
            padding: 7px 12px;
            border-radius: 20px;
            color: #475569;
            font-size: 12px;
            font-weight: 800;
            white-space: nowrap;
        }

        /* REVIEW LIST */
        .review-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .review-card h3 {
            color: #111827;
            font-size: 15px;
            margin: 0 0 9px;
        }

        .review-card p {
            color: #475569;
            font-size: 14px;
            line-height: 1.7;
            margin: 10px 0 0;
            overflow-wrap: anywhere;
            white-space: normal;
        }

        /* REVIEW METADATA */
        .review-meta {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            color: #64748b;
            font-size: 12px;
            margin-bottom: 5px;
        }

        .review-meta strong {
            font-weight: 800;
            color: #64748b;
        }

        /* STAR RATING */
        .stars {
            display: flex;
            align-items: center;
            gap: 3px;
            margin-top: 4px;
            white-space: nowrap;
            font-size: 21px;
            line-height: 1.4;
        }

        .stars .filled {
            color: #eab308;
        }

        .stars .empty {
            color: #cbd5e1;
        }

        /* FIXED CUSTOMER COMMENT */
        .review-page .review-card .review-comment {
            display: block;
            margin: 16px 0 0;
            padding: 15px 17px;
            background: #f8fafc;
            border: 1px solid #eef1f5;
            border-radius: 10px;
            color: #334155;
            font-size: 14px;
            line-height: 1.7;
            text-align: left;
            white-space: pre-line;
            overflow-wrap: anywhere;
        }

        /* SELLER RESPONSE */
        .seller-reply {
            margin-top: 18px;
            padding: 17px 18px;
            border-left: 3px solid #e63946;
            border-radius: 9px;
            background: #fff8f8;
        }

        .seller-reply-header {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 10px;
        }

        .seller-reply-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            border-radius: 7px;
            background: #ffe4e6;
            color: #e63946;
            font-size: 14px;
            font-weight: 800;
        }

        .seller-reply strong {
            color: #111827;
            font-size: 13px;
        }

        .review-page .seller-reply p {
            margin: 0;
            padding: 0;
            color: #475569;
            font-size: 13px;
            line-height: 1.7;
            text-align: left;
            white-space: pre-line;
            overflow-wrap: anywhere;
        }

        /* NO REVIEWS */
        .review-card.empty {
            text-align: center;
            padding: 40px 20px;
        }

        .review-card.empty h3 {
            margin: 0 0 10px;
            color: #111827;
            font-size: 18px;
        }

        .review-card.empty p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
        }

        /* REVIEW FORM PANEL */
        .review-form-panel {
            position: sticky;
            top: 90px;
        }

        .review-form-panel h2 {
            margin: 0 0 15px;
            font-size: 22px;
            color: #111827;
        }

        .review-form-panel .helper {
            color: #64748b;
            font-size: 13px;
            line-height: 1.7;
            margin: 0 0 18px;
            text-align: left;
            white-space: normal;
        }

        /* REVIEW FORM */
        .review-form {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .review-form label {
            font-size: 13px;
            font-weight: 800;
            color: #334155;
        }

        .review-form select,
        .review-form textarea {
            width: 100%;
            border: 1px solid #d1d5db;
            border-radius: 9px;
            padding: 12px;
            font: inherit;
            font-size: 14px;
            color: #111827;
            background: white;
        }

        .review-form textarea {
            resize: vertical;
            min-height: 135px;
        }

        .review-form select:focus,
        .review-form textarea:focus {
            outline: none;
            border-color: #e63946;
            box-shadow:
                0 0 0 3px rgba(230, 57, 70, 0.1);
        }

        /* BUTTONS */
        .review-submit,
        .review-action {
            display: inline-block;
            border: 0;
            border-radius: 9px;
            padding: 13px 21px;
            background: #e63946;
            color: white;
            text-align: center;
            font-family: inherit;
            font-size: 14px;
            font-weight: 800;
            cursor: pointer;
            text-decoration: none;
        }

        .review-submit:hover,
        .review-action:hover {
            background: #c92f3b;
            color: white;
        }

        /* FIXED ALREADY REVIEWED STATE */
        .reviewed-state {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 12px;
            text-align: left;
        }

        .reviewed-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 46px;
            height: 46px;
            border-radius: 50%;
            background: #dcfce7;
            color: #15803d;
            font-size: 23px;
            font-weight: 800;
        }

        .reviewed-state h3 {
            margin: 0;
            color: #111827;
            font-size: 18px;
            font-weight: 800;
        }

        .review-page .reviewed-description {
            margin: 0;
            padding: 0;
            color: #64748b;
            font-size: 13px;
            line-height: 1.7;
            text-align: left;
            white-space: normal;
        }

        .reviewed-state .review-action {
            margin-top: 10px;
            width: 100%;
        }

        /* INFO STATE */
        .review-info-state {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 15px;
        }

        .review-page .review-info-state p {
            margin: 0;
            color: #64748b;
            font-size: 13px;
            line-height: 1.7;
            text-align: left;
            white-space: normal;
        }

        .review-info-state .review-action {
            width: 100%;
        }

        /* SUCCESS AND ERROR MESSAGES */
        .review-notice {
            padding: 14px 17px;
            border-radius: 9px;
            margin-bottom: 20px;
            font-size: 14px;
            line-height: 1.6;
        }

        .review-success {
            color: #166534;
            border: 1px solid #bbf7d0;
            background: #f0fdf4;
        }

        .review-error {
            color: #991b1b;
            border: 1px solid #fecaca;
            background: #fef2f2;
        }

        /* COMPACT FOOTER */
        .review-page footer.review-footer {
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

        .review-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 16px;
        }

        .review-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 12px;
        }

        /* TABLET */
        @media (max-width: 850px) {
            .review-layout {
                grid-template-columns: 1fr;
            }

            .review-form-panel {
                position: static;
            }

            .review-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .review-page .navbar nav {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }
        }

        /* MOBILE */
        @media (max-width: 580px) {
            .review-page main.review-main {
                padding: 28px 15px 55px;
            }

            .review-product {
                padding: 16px;
                gap: 14px;
            }

            .review-product-image {
                width: 75px;
                height: 95px;
            }

            .review-product h2 {
                font-size: 17px;
            }

            .review-card {
                padding: 20px;
            }

            .review-main h1 {
                font-size: 30px;
            }

            .review-meta {
                align-items: flex-start;
            }
        }
    </style>
</head>

<body class="review-page">

    <!-- CUSTOMER NAVIGATION -->
    <header class="navbar">

        <a href="/customer" class="logo">
            <img
                src="/images/PokeVerse-logo.png"
                alt="PokeVerse Logo">
        </a>

        <nav>
            <a href="/customer">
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

        <div class="nav-buttons">

            <#if loggedIn?? && loggedIn>

                <a href="/customer/profile"
                   class="login-btn">
                    Account
                </a>

                <form
                    action="/customer/logout"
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

    <!-- MAIN CONTENT -->
    <main class="review-main">

        <!-- BACK LINK -->
        <div class="review-breadcrumb">

            <a href="/customer/search">
                ← Back to Shop Cards
            </a>

        </div>

        <!-- PAGE HEADING -->
        <p class="review-eyebrow">
            POKEVERSE MARKETPLACE
        </p>

        <h1>Customer Reviews</h1>

        <p class="review-intro">
            Read customer feedback and seller replies.
            Purchased a card? Share your experience.
        </p>

        <!-- ERROR MESSAGE -->
        <#if error??>

            <div class="review-notice review-error"
                 role="alert">
                ${error}
            </div>

        </#if>

        <!-- SUCCESS MESSAGE -->
        <#if success??>

            <div class="review-notice review-success"
                 role="status">
                ${success}
            </div>

        </#if>

        <!-- CARD INFORMATION -->
        <section
            class="review-product"
            aria-label="Card being reviewed">

            <!-- PRODUCT IMAGE -->
            <div class="review-product-image">

                <#if (card.imageUrl)?has_content
                    && (card.imageUrl?starts_with("/")
                        || card.imageUrl?starts_with("https://")
                        || card.imageUrl?starts_with("http://"))
                    && !card.imageUrl?contains("example.com")>

                    <img
                        src="${card.imageUrl}"
                        alt="${card.name!'Pokémon card'}"
                        onerror="this.onerror=null;this.src='/images/poke.png';">

                <#else>

                    <img
                        src="/images/poke.png"
                        alt="Pokémon card image unavailable">

                </#if>

            </div>

            <!-- PRODUCT DETAILS -->
            <div>

                <h2>
                    ${card.name!'Unnamed card'}
                </h2>

                <p>
                    Condition: ${card.condition!'Not specified'}
                </p>

            </div>

        </section>

        <!-- REVIEWS AND FORM -->
        <div class="review-layout">

            <!-- LEFT: EXISTING REVIEWS -->
            <section aria-label="Customer reviews">

                <div class="section-head">

                    <h2>Reviews</h2>

                    <span class="review-count">
                        ${reviews?size}
                        <#if reviews?size == 1>
                            review
                        <#else>
                            reviews
                        </#if>
                    </span>

                </div>

                <!-- REVIEW LIST -->
                <div class="review-list">

                    <#if reviews?has_content>

                        <#list reviews as review>

                            <article class="review-card">

                                <!-- REVIEW HEADER -->
                                <div class="review-meta">

                                    <strong>
                                        Customer review
                                    </strong>

                                    <span>
                                        ${review.createdAt().getMonthValue()?string("00")}/${review.createdAt().getDayOfMonth()?string("00")}/${review.createdAt().getYear()?c}
                                    </span>

                                </div>

                                <!-- STAR RATING -->
                                <div
                                    class="stars"
                                    aria-label="${review.rating()?c} out of 5 stars">

                                    <#list 1..5 as star>

                                        <span
                                            class="<#if star lte review.rating()>filled<#else>empty</#if>"
                                            aria-hidden="true">★</span>

                                    </#list>

                                </div>

                                <!-- FIXED CUSTOMER COMMENT -->
                                <p class="review-comment">${review.comment()}</p>

                                <!-- PROVIDER RESPONSE -->
                                <#if (review.sellerReply())?has_content>

                                    <div class="seller-reply">

                                        <div class="seller-reply-header">

                                            <span
                                                class="seller-reply-icon"
                                                aria-hidden="true">
                                                ↳
                                            </span>

                                            <strong>
                                                Seller Response
                                            </strong>

                                        </div>

                                        <p>${review.sellerReply()}</p>

                                    </div>

                                </#if>

                            </article>

                        </#list>

                    <#else>

                        <!-- NO REVIEWS -->
                        <div class="review-card empty">

                            <h3>No reviews yet</h3>

                            <p>
                                Be the first eligible customer
                                to review this Pokémon card.
                            </p>

                        </div>

                    </#if>

                </div>

            </section>

            <!-- RIGHT: WRITE REVIEW PANEL -->
            <aside class="review-card review-form-panel">

                <h2>Write a Review</h2>

                <!-- CUSTOMER NOT LOGGED IN -->
                <#if !loggedIn>

                    <div class="review-info-state">

                        <p>
                            Sign in to review a card
                            you've purchased.
                        </p>

                        <a
                            href="/customer/login"
                            class="review-action">
                            Login
                        </a>

                    </div>

                <!-- CUSTOMER ALREADY REVIEWED -->
                <#elseif alreadyReviewed>

                    <div class="reviewed-state">

                        <!-- CONFIRMATION ICON -->
                        <div
                            class="reviewed-icon"
                            aria-hidden="true">
                            ✓
                        </div>

                        <!-- CONFIRMATION HEADING -->
                        <h3>Review Submitted</h3>

                        <!-- FIXED CONFIRMATION MESSAGE -->
                        <p class="reviewed-description">You've already reviewed this card. Your review is visible to other customers.</p>

                        <!-- BACK BUTTON -->
                        <a
                            href="/customer/orders"
                            class="review-action">
                            Back to My Orders
                        </a>

                    </div>

                <!-- NOT ELIGIBLE TO REVIEW -->
                <#elseif !canReview>

                    <div class="review-info-state">

                        <p>
                            Only customers who have
                            purchased this card can
                            write a review.
                        </p>

                        <a
                            href="/customer/search"
                            class="review-action">
                            Shop Cards
                        </a>

                    </div>

                <!-- ELIGIBLE TO WRITE A REVIEW -->
                <#else>

                    <p class="helper">
                        Tell other collectors about
                        this card and your experience.
                        One review per purchased listing.
                    </p>

                    <form
                        class="review-form"
                        action="/customer/reviews/card/${card.id?c}"
                        method="post">

                        <!-- RATING -->
                        <label for="rating">
                            Your Rating
                        </label>

                        <select
                            id="rating"
                            name="rating"
                            required>

                            <option value="5">
                                ★★★★★ — 5 stars
                            </option>

                            <option value="4">
                                ★★★★☆ — 4 stars
                            </option>

                            <option value="3">
                                ★★★☆☆ — 3 stars
                            </option>

                            <option value="2">
                                ★★☆☆☆ — 2 stars
                            </option>

                            <option value="1">
                                ★☆☆☆☆ — 1 star
                            </option>

                        </select>

                        <!-- COMMENT -->
                        <label for="comment">
                            Your Review
                        </label>

                        <textarea
                            id="comment"
                            name="comment"
                            maxlength="2000"
                            required
                            placeholder="What should other collectors know about this card?"></textarea>

                        <!-- SUBMIT -->
                        <button
                            class="review-submit"
                            type="submit">
                            Post Review
                        </button>

                    </form>

                </#if>

            </aside>

        </div>

    </main>

    <!-- COMPACT FOOTER -->
    <footer class="review-footer">

        <h3>PokeVerse</h3>

        <p>Buy. Sell. Collect.</p>

        <p>CSC 340 Software Engineering Project</p>

    </footer>

</body>
</html>
