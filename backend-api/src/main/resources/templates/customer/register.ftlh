
<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Create Account | PokeVerse</title>

    <link rel="icon"
          type="image/png"
          href="/images/poke.png">

    <link rel="stylesheet" href="/css/base.css">

    <style>
        body.customer-auth {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: #f6f7fb;
        }

        /* NAVIGATION - MATCH OTHER CUSTOMER PAGES */
        .customer-auth .navbar {
            min-height: 70px;
            padding: 8px 6%;
        }

        .customer-auth .logo img {
            height: 52px;
            width: auto;
        }

        .customer-auth .navbar nav {
            display: flex;
            align-items: center;
            gap: 26px;
        }

        .customer-auth .navbar nav a {
            font-size: 15px;
        }

        .customer-auth .nav-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .customer-auth .nav-buttons form {
            margin: 0;
        }

        .customer-auth .nav-buttons .login-btn,
        .customer-auth .nav-buttons .signup-btn {
            padding: 10px 17px;
            border-radius: 9px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
        }

        /* Active Login button */
.customer-auth .nav-buttons .login-btn[aria-current="page"] {
    border-color: #e63946;
    color: #e63946;
}

/* Active Sign Up button */
.customer-auth .nav-buttons .signup-btn[aria-current="page"] {
    background: #e63946;
    border-color: #e63946;
    color: #ffffff;
}

        /* MAIN AREA */
        .customer-auth main.auth-stage {
            width: 100%;
            max-width: none;
            margin: 0;
            padding: 24px 18px 32px;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: left;
            background: #f6f7fb;
        }

        /* COMPACT CARD */
        .customer-auth .auth-card {
            position: relative;
            width: 100%;
            max-width: 480px;
            padding: 28px 34px 25px;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .customer-auth .auth-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(
                90deg,
                #e63946,
                #f6a34b
            );
        }

        /* HEADINGS */
        .customer-auth .auth-eyebrow {
            margin: 0 0 8px;
            color: #e63946;
            font-size: 11px;
            letter-spacing: 1.6px;
            font-weight: 800;
        }

        .customer-auth .auth-card h1 {
            margin: 0 0 8px;
            color: #111827;
            font-size: 29px;
            line-height: 1.2;
        }

        .customer-auth .auth-description {
            margin: 0 0 18px;
            color: #64748b;
            font-size: 13px;
            line-height: 1.6;
        }

        /* FORM */
        .customer-auth .auth-form {
            display: flex;
            flex-direction: column;
            gap: 13px;
        }

        .customer-auth .field {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .customer-auth .field label {
            font-size: 13px;
            font-weight: 700;
            color: #334155;
        }

        .customer-auth .field input {
            width: 100%;
            height: 43px;
            min-height: 43px;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            background: white;
            color: #111827;
            font-family: inherit;
            font-size: 14px;
            outline: none;
        }

        .customer-auth .field input:focus {
            border-color: #e63946;
            box-shadow: 0 0 0 3px
                rgba(230,57,70,0.10);
        }

        .customer-auth .field input::placeholder {
            color: #9ca3af;
        }

        .customer-auth .field-hint {
            margin: 0;
            color: #64748b;
            font-size: 11px;
        }

        /* CREATE ACCOUNT BUTTON */
        .customer-auth .auth-submit {
            width: 100%;
            height: 45px;
            min-height: 45px;
            margin-top: 3px;
            border: none;
            border-radius: 8px;
            background: #e63946;
            color: white;
            font-family: inherit;
            font-size: 14px;
            font-weight: 800;
            cursor: pointer;
        }

        .customer-auth .auth-submit:hover {
            background: #c92f3b;
        }

        /* LOGIN LINK */
        .customer-auth .auth-switch {
            margin: 17px 0 0;
            text-align: center;
            color: #64748b;
            font-size: 13px;
        }

        .customer-auth .auth-switch a {
            color: #e63946;
            font-weight: 800;
        }

        /* FEEDBACK */
        .customer-auth .auth-message {
            padding: 11px 13px;
            margin-bottom: 15px;
            border-radius: 8px;
            font-size: 13px;
        }

        .customer-auth .auth-error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        .customer-auth .auth-success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
        }

        /* COMPACT FOOTER */
        body.customer-auth footer.auth-footer {
            margin-top: auto;
            min-height: 0;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            gap: 8px 20px;
            background: #111827;
        }

        .customer-auth .auth-footer h3 {
            margin: 0;
            color: #ffca3a;
            font-size: 15px;
        }

        .customer-auth .auth-footer p {
            margin: 0;
            color: #d1d5db;
            font-size: 11px;
        }

        /* TABLET AND MOBILE */
        @media (max-width: 850px) {
            .customer-auth .navbar {
                flex-wrap: wrap;
                justify-content: space-between;
                gap: 12px;
            }

            .customer-auth .navbar nav {
                display: flex;
                order: 3;
                width: 100%;
                justify-content: center;
                flex-wrap: wrap;
                gap: 12px 18px;
            }

            .customer-auth .nav-buttons {
                display: flex;
            }
        }

        @media (max-width: 600px) {
            .customer-auth .navbar {
                padding: 10px 5%;
            }

            .customer-auth .navbar nav a {
                font-size: 13px;
            }

            .customer-auth .nav-buttons .login-btn,
            .customer-auth .nav-buttons .signup-btn {
                padding: 9px 12px;
                font-size: 12px;
            }

            .customer-auth main.auth-stage {
                padding: 25px 12px;
            }

            .customer-auth .auth-card {
                padding: 25px 22px;
            }

            .customer-auth .auth-card h1 {
                font-size: 26px;
            }
        }
    </style>
</head>

<body class="customer-auth">

    <!-- NAVIGATION -->
    <header class="navbar">

        <a href="<#if loggedIn?? && loggedIn>/customer<#else>/</#if>"
           class="logo">
            <img
                src="/images/PokeVerse-logo.png"
                alt="PokeVerse Logo">
        </a>

        <nav aria-label="Customer navigation">
            <a href="<#if loggedIn?? && loggedIn>/customer<#else>/</#if>">Home</a>
            <a href="/customer/search">Shop Cards</a>
            <a href="/customer/cart">Cart</a>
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
                    <button class="login-btn"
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
                   class="signup-btn"
                   aria-current="page">
                    Sign Up
                </a>

            </#if>

        </div>
    </header>

    <!-- REGISTRATION -->
    <main class="auth-stage">

        <section class="auth-card">

            <p class="auth-eyebrow">
                JOIN POKEVERSE
            </p>

            <h1>Create Account</h1>

            <p class="auth-description">
                Join the Pokémon card marketplace.
                Create your account to start collecting.
            </p>

            <!-- MESSAGES -->
            <#if error??>
                <div class="auth-message auth-error"
                     role="alert">
                    ${error}
                </div>
            </#if>

            <#if success??>
                <div class="auth-message auth-success"
                     role="status">
                    ${success}
                </div>
            </#if>

            <!-- FORM -->
            <form class="auth-form"
                  action="/register"
                  method="post">

                <!-- NAME -->
                <div class="field">
                    <label for="reg-name">
                        Full Name
                    </label>

                    <input
                        id="reg-name"
                        name="name"
                        type="text"
                        maxlength="100"
                        value="${name!''}"
                        placeholder="Enter your full name"
                        autocomplete="name"
                        required>
                </div>

                <!-- EMAIL -->
                <div class="field">
                    <label for="reg-email">
                        Email
                    </label>

                    <input
                        id="reg-email"
                        name="email"
                        type="email"
                        maxlength="254"
                        value="${email!''}"
                        placeholder="Enter your email"
                        autocomplete="email"
                        required>
                </div>

                <!-- PASSWORD -->
                <div class="field">
                    <label for="reg-password">
                        Password
                    </label>

                    <input
                        id="reg-password"
                        name="password"
                        type="password"
                        minlength="8"
                        placeholder="Create password"
                        autocomplete="new-password"
                        required>

                    <p class="field-hint">
                        At least 8 characters.
                    </p>
                </div>

                <!-- CONFIRM PASSWORD -->
                <div class="field">
                    <label for="reg-confirm">
                        Confirm Password
                    </label>

                    <input
                        id="reg-confirm"
                        name="confirmPassword"
                        type="password"
                        minlength="8"
                        placeholder="Confirm password"
                        autocomplete="new-password"
                        required>
                </div>

                <button class="auth-submit"
                        type="submit">
                    Create Account
                </button>

            </form>

            <p class="auth-switch">
                Already have an account?
                <a href="/customer/login">Login</a>
            </p>

        </section>

    </main>

    <!-- FOOTER -->
    <footer class="auth-footer">
        <h3>PokeVerse</h3>
        <p>Buy. Sell. Collect.</p>
        <p>CSC 340 Software Engineering Project</p>
    </footer>

</body>
</html>
