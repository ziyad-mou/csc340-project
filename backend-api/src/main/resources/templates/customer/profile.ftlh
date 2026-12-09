
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Account | PokeVerse</title>

    <link rel="icon" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">

    <style>
        /* PAGE */
        body.account-customer-page {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f7f8fc;
        }

        /* MATCHING CUSTOMER HEADER */
        .account-customer-page .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .account-customer-page .logo img {
            height: 52px;
            width: auto;
        }

        .account-customer-page .navbar nav {
            gap: 26px;
        }

        .account-customer-page .navbar nav a {
            font-size: 15px;
        }

        .account-customer-page .nav-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .account-customer-page .nav-buttons form {
            margin: 0;
        }

        .account-customer-page .login-btn,
        .account-customer-page .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
        }

        .account-customer-page .account-active {
            color: #e63946;
            border-color: #e63946;
        }

        /* MAIN ACCOUNT PAGE */
        .account-customer-page main.account-page {
            width: 100%;
            max-width: 1150px;
            margin: 0 auto;
            padding: 60px 28px 90px;
            flex: 1;
            text-align: left;
        }

        /* PAGE HEADING */
        .eyebrow {
            color: #e63946;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .account-heading {
            margin-bottom: 35px;
        }

        .account-heading h1 {
            font-size: 44px;
            color: #111827;
            margin: 10px 0;
        }

        .description {
            color: #6b7280;
            font-size: 16px;
            line-height: 1.6;
        }

        /* ACCOUNT GRID */
        .account-grid {
            display: grid;
            grid-template-columns: 340px minmax(0, 1fr);
            gap: 26px;
            align-items: start;
        }

        /* ACCOUNT PANELS */
        .account-panel {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            padding: 32px;
            box-shadow: 0 8px 28px rgba(0,0,0,0.04);
        }

        .account-panel h2 {
            font-size: 23px;
            color: #111827;
            margin: 0 0 12px;
        }

        /* PROFILE AVATAR */
        .avatar {
            width: 75px;
            height: 75px;
            border-radius: 50%;
            background: #fff1f2;
            color: #e63946;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 22px;
            font-size: 32px;
        }

        /* ACCOUNT DETAILS */
        .profile-detail {
            padding: 17px 0;
            border-bottom: 1px solid #e5e7eb;
            overflow-wrap: anywhere;
        }

        .profile-detail span {
            display: block;
            color: #6b7280;
            font-size: 13px;
            margin-bottom: 6px;
        }

        .profile-detail strong {
            color: #111827;
            font-size: 15px;
        }

        /* PURCHASE HISTORY LINK */
        .quick-link {
            display: block;
            background: #fff1f2;
            color: #be2534;
            border-radius: 10px;
            padding: 16px;
            margin-top: 25px;
            font-weight: bold;
            text-decoration: none;
        }

        .quick-link:hover {
            background: #ffe4e6;
        }

        /* SECTION HEADINGS */
        .section-title {
            font-size: 17px;
            color: #111827;
            margin: 35px 0 18px;
            padding-bottom: 12px;
            border-bottom: 1px solid #e5e7eb;
        }

        /* PROFILE FORM */
        .profile-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            font-size: 14px;
            font-weight: bold;
            color: #374151;
        }

        .form-group input {
            width: 100%;
            min-height: 52px;
            padding: 12px 15px;
            border: 1px solid #d1d5db;
            border-radius: 9px;
            font-size: 15px;
            font-family: inherit;
            background: white;
            color: #111827;
        }

        .form-group input:focus {
            outline: none;
            border-color: #e63946;
            box-shadow: 0 0 0 3px rgba(230,57,70,0.12);
        }

        /* SIDE BY SIDE ADDRESS FIELDS */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-hint {
            font-size: 13px;
            color: #6b7280;
            margin: 0;
        }

        /* FORM BUTTONS */
        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 18px;
        }

        .save-btn {
            padding: 15px 30px;
            border: none;
            border-radius: 9px;
            background: #e63946;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .save-btn:hover {
            background: #c92f3b;
        }

        .back-btn {
            display: inline-block;
            padding: 15px 24px;
            border: 1px solid #d1d5db;
            border-radius: 9px;
            background: white;
            color: #374151;
            font-weight: bold;
            text-decoration: none;
        }

        .back-btn:hover {
            background: #f3f4f6;
        }

        /* MESSAGES */
        .message {
            padding: 15px 18px;
            border-radius: 10px;
            margin-bottom: 24px;
        }

        .success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
        }

        .error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        [hidden] {
            display: none !important;
        }

        /* FOOTER */
        .account-customer-page footer {
            margin-top: auto;
        }

        /* TABLET */
        @media (max-width: 850px) {
            .account-customer-page .navbar {
                flex-wrap: wrap;
                justify-content: center;
                gap: 12px;
            }

            .account-customer-page .navbar nav {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 16px;
            }

            .account-grid {
                grid-template-columns: 1fr;
            }

            .account-customer-page main.account-page {
                padding: 40px 20px 70px;
            }
        }

        /* MOBILE */
        @media (max-width: 540px) {
            .form-row {
                grid-template-columns: 1fr;
            }

            .account-panel {
                padding: 22px;
            }

            .account-heading h1 {
                font-size: 34px;
            }

            .form-actions {
                flex-direction: column;
            }

            .save-btn,
            .back-btn {
                width: 100%;
                text-align: center;
            }

            .account-customer-page main.account-page {
                padding: 28px 15px 55px;
            }
        }
    </style>
</head>

<body class="account-customer-page">

    <!-- NAVIGATION -->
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
                   class="login-btn account-active"
                   aria-current="page">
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

    <!-- MAIN CONTENT -->
    <main class="account-page">

        <!-- ACCOUNT HEADER -->
        <div class="account-heading">

            <p class="eyebrow">
                POKEVERSE CUSTOMER
            </p>

            <h1>My Account</h1>

            <p class="description">
                Manage your personal information
                and shipping details.
            </p>

        </div>

        <!-- ERROR MESSAGE -->
        <#if error??>
            <div class="message error" role="alert">
                ${error}
            </div>
        </#if>

        <!-- SUCCESS MESSAGE -->
        <#if success??>
            <div class="message success" role="status">
                ${success}
            </div>
        </#if>

        <!-- ACCOUNT GRID -->
        <div class="account-grid">

            <!-- LEFT: ACCOUNT OVERVIEW -->
            <aside class="account-panel">

                <div class="avatar" aria-hidden="true">
                    &#9786;
                </div>

                <h2>Account Overview</h2>

                <p class="description">
                    Your PokeVerse customer information.
                </p>

                <!-- FULL NAME -->
                <div class="profile-detail">

                    <span>Full Name</span>

                    <strong>
                        ${name!''}
                    </strong>

                </div>

                <!-- EMAIL -->
                <div class="profile-detail">

                    <span>Email Address</span>

                    <strong>
                        ${email!''}
                    </strong>

                </div>

                <!-- SAVED SHIPPING ADDRESS STATUS -->
                <div class="profile-detail">

                    <span>Shipping Address</span>

                    <strong>
                        <#if shippingAddress?has_content>
                            Address saved
                        <#else>
                            Not added yet
                        </#if>
                    </strong>

                </div>

                <!-- PURCHASE HISTORY -->
                <a href="/customer/orders"
                   class="quick-link">
                    View Purchase History →
                </a>

            </aside>

            <!-- RIGHT: PERSONAL INFORMATION -->
            <section class="account-panel">

                <h2>Personal Information</h2>

                <p class="description">
                    Edit your details and save your changes.
                </p>

                <!-- PROFILE FORM -->
                <form
                    class="profile-form"
                    id="profile-form"
                    action="/customer/profile"
                    method="post">

                    <!-- FULL NAME -->
                    <div class="form-group">

                        <label for="profile-name">
                            Full Name
                        </label>

                        <input
                            id="profile-name"
                            name="name"
                            type="text"
                            maxlength="100"
                            value="${name!''}"
                            autocomplete="name"
                            required>

                    </div>

                    <!-- EMAIL -->
                    <div class="form-group">

                        <label for="profile-email">
                            Email Address
                        </label>

                        <input
                            id="profile-email"
                            name="email"
                            type="email"
                            maxlength="254"
                            value="${email!''}"
                            autocomplete="email"
                            required>

                    </div>

                    <!-- SHIPPING ADDRESS HEADER -->
                    <h3 class="section-title">
                        Shipping Address
                    </h3>

                    <p class="form-hint">
                        Optional. Complete these fields when you
                        want to save a delivery address.
                    </p>

                    <!-- STREET -->
                    <div class="form-group">

                        <label for="street">
                            Street Address
                        </label>

                        <input
                            id="street"
                            type="text"
                            maxlength="100"
                            autocomplete="address-line1"
                            placeholder="123 Main Street">

                    </div>

                    <!-- APARTMENT -->
                    <div class="form-group">

                        <label for="unit">
                            Apartment / Suite / Unit
                        </label>

                        <input
                            id="unit"
                            type="text"
                            maxlength="50"
                            autocomplete="address-line2"
                            placeholder="Apt 4B (optional)">

                    </div>

                    <!-- CITY AND STATE -->
                    <div class="form-row">

                        <!-- CITY -->
                        <div class="form-group">

                            <label for="city">
                                City
                            </label>

                            <input
                                id="city"
                                type="text"
                                maxlength="60"
                                autocomplete="address-level2"
                                placeholder="Greensboro">

                        </div>

                        <!-- STATE -->
                        <div class="form-group">

                            <label for="region">
                                State / Province
                            </label>

                            <input
                                id="region"
                                type="text"
                                maxlength="60"
                                autocomplete="address-level1"
                                placeholder="NC">

                        </div>

                    </div>

                    <!-- ZIP AND COUNTRY -->
                    <div class="form-row">

                        <!-- POSTAL CODE -->
                        <div class="form-group">

                            <label for="postal">
                                ZIP / Postal Code
                            </label>

                            <input
                                id="postal"
                                type="text"
                                maxlength="20"
                                autocomplete="postal-code"
                                placeholder="27401">

                        </div>

                        <!-- COUNTRY -->
                        <div class="form-group">

                            <label for="country">
                                Country
                            </label>

                            <input
                                id="country"
                                type="text"
                                maxlength="50"
                                autocomplete="country-name"
                                placeholder="United States">

                        </div>

                    </div>

                    <!-- HIDDEN SHIPPING ADDRESS VALUE -->
                    <!--
                        The existing Java controller expects
                        one shippingAddress field.

                        JavaScript combines the six visible
                        fields into this hidden value.
                    -->
                    <input
                        type="hidden"
                        id="shippingAddress"
                        name="shippingAddress"
                        value="${shippingAddress!''}">

                    <!-- CLIENT-SIDE ADDRESS ERROR -->
                    <p
                        id="address-error"
                        class="message error"
                        role="alert"
                        hidden>
                    </p>

                    <!-- FORM ACTIONS -->
                    <div class="form-actions">

                        <button
                            class="save-btn"
                            type="submit">
                            Save Changes
                        </button>

                        <a
                            href="/customer/search"
                            class="back-btn">
                            Back to Shop
                        </a>

                    </div>

                </form>

            </section>

        </div>

    </main>

    <!-- FOOTER -->
    <footer>
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

    <!-- SHIPPING ADDRESS HANDLING -->
    <script>
        const form =
            document.getElementById("profile-form");

        const hiddenAddress =
            document.getElementById("shippingAddress");

        const addressError =
            document.getElementById("address-error");

        const fieldIds = [
            "street",
            "unit",
            "city",
            "region",
            "postal",
            "country"
        ];

        // Load saved shipping address into the
        // six separate address inputs.
        const savedAddress = hiddenAddress.value;

        if (savedAddress.includes("\n")) {

            const parts = savedAddress.split("\n");

            fieldIds.forEach((id, index) => {
                document.getElementById(id).value =
                    parts[index] || "";
            });

        } else if (savedAddress.trim()) {

            // Preserve older single-line addresses.
            document.getElementById("street").value =
                savedAddress;

        } else {

            // Default country for a new address.
            document.getElementById("country").value =
                "United States";

        }

        // Validate address and prepare it for
        // the existing Spring Boot controller.
        form.addEventListener("submit", function (event) {

            const values = fieldIds.map(id =>
                document.getElementById(id)
                    .value.trim()
                    .replace(/\s+/g, " ")
            );

            const [
                street,
                unit,
                city,
                region,
                postal,
                country
            ] = values;

            // The address is optional.
            // If entered, the required address
            // parts must be completed.
            const hasAddress = [
                street,
                unit,
                city,
                region,
                postal
            ].some(value => value.length > 0);

            if (
                hasAddress &&
                (
                    !street ||
                    !city ||
                    !region ||
                    !postal ||
                    !country
                )
            ) {

                event.preventDefault();

                addressError.hidden = false;

                addressError.textContent =
                    "Please complete Street Address, City, State, " +
                    "ZIP / Postal Code, and Country.";

                return;
            }

            // Store the six fields in the same
            // format expected by the backend.
            const combined =
                hasAddress ? values.join("\n") : "";

            // Match the database length limit.
            if (combined.length > 255) {

                event.preventDefault();

                addressError.hidden = false;

                addressError.textContent =
                    "The shipping address is too long. " +
                    "Please shorten it to 255 characters total.";

                return;
            }

            // Address is valid.
            addressError.hidden = true;

            // Submit to the existing controller.
            hiddenAddress.value = combined;

        });
    </script>

</body>
</html>
