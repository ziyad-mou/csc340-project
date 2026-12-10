<#ftl output_format="HTML" auto_esc=true>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Seller profile | PokeVerse</title>
    <link rel="stylesheet" href="/css/base.css">
    <link rel="stylesheet" href="/css/provider.css">
</head>
<body>
    <nav class="seller-nav" aria-label="Seller navigation">
        <a href="/">Home</a>

        <#if providerId??>
            <a href="/seller/profile/${providerId?c}"
               aria-current="page">My shop</a>
            <a href="/seller/profile/${providerId?c}/listings">Inventory</a>
            <a href="/seller/profile/${providerId?c}/statistics">Statistics</a>
            <a href="/seller/profile/${providerId?c}/reviews">Reviews</a>
        <#else>
            <a href="/seller/login">Seller login</a>
        </#if>

        <form method="post" action="/seller/logout">
            <button type="submit" class="secondary">Log out</button>
        </form>
    </nav>

    <main class="seller-main" id="content">
        <div class="page-heading">
            <h1>Seller profile</h1>
        </div>

        <section class="panel" aria-label="Shop information">
            <#if error??>
                <p role="alert">${error}</p>
            <#else>
                <h2>${storeName}</h2>
                <p>${email}</p>
                <p>${biography!""}</p>

                <div class="button-row">
                    <a class="button secondary"
                       href="/seller/profile/${providerId?c}/edit">
                        Edit profile
                    </a>

                    <a class="button"
                       href="/seller/profile/${providerId?c}/listings">
                        View listings
                    </a>

                    <a class="button secondary"
                       href="/seller/profile/${providerId?c}/statistics">
                        Sales statistics
                    </a>

                    <a class="button secondary"
                       href="/seller/profile/${providerId?c}/reviews">
                        Buyer reviews
                    </a>
                </div>

                <#if deleteError??>
                    <p role="alert">${deleteError}</p>
                </#if>

                <div class="button-row">
                    <form method="post"
                          action="/seller/profile/${providerId?c}/delete"
                          onsubmit="return confirm('Remove this seller profile?')">

                        <button type="submit" class="danger">
                            Remove profile
                        </button>
                    </form>
                </div>
            </#if>
        </section>
    </main>
</body>
</html>