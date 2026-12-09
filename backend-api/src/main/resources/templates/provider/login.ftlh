<#ftl output_format="HTML" auto_esc=true>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Seller login | PokeVerse</title>
    <link rel="icon" href="/images/poke.png">
    <link rel="stylesheet" href="/css/base.css">
    <link rel="stylesheet" href="/css/provider.css">
</head>
<body>
    <header class="navbar">
        <a class="logo" href="/">
            <img src="/images/PokeVerse-logo.png" alt="PokeVerse home">
        </a>
        <span class="seller-label">SELLER CENTER</span>
    </header>

    <nav class="seller-nav" aria-label="Seller navigation">
        <a href="/">Home</a>
        <a href="/seller/profile/new">Create seller profile</a>
    </nav>

    <main class="seller-main" id="content">
        <section class="panel" style="max-width:480px;margin:0 auto">
            <div class="page-heading">
                <h1>Seller login</h1>
                <p>Sign in to manage your shop.</p>
            </div>

            <#if error??>
                <p role="alert">${error}</p>
            </#if>

            <#if notice??>
                <p role="status">${notice}</p>
            </#if>

            <form method="post" action="/seller/login">
                <label for="seller-email">
                    Email
                    <input id="seller-email"
                           name="email"
                           type="email"
                           value="${email!''}"
                           maxlength="254"
                           autocomplete="username"
                           required>
                </label>

                <label for="seller-password">
                    Password
                    <input id="seller-password"
                           name="password"
                           type="password"
                           maxlength="72"
                           autocomplete="current-password"
                           required>
                </label>

                <button type="submit">Log in</button>
            </form>

            <a class="action-link" href="/seller/profile/new">
                Create a seller profile
            </a>
        </section>
    </main>
</body>
</html>