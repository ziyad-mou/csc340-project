<#ftl output_format="HTML" auto_esc=true>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sales statistics | PokeVerse</title>
    <link rel="stylesheet" href="/css/base.css">
    <link rel="stylesheet" href="/css/provider.css">
</head>
<body>
    <nav class="seller-nav" aria-label="Seller navigation">
        <a href="/">Home</a>
        <a href="/seller/profile/${providerId?c}">My shop</a>
        <a href="/seller/profile/${providerId?c}/listings">Inventory</a>
        <a href="/seller/profile/${providerId?c}/statistics"
           aria-current="page">Statistics</a>
        <a href="/seller/profile/${providerId?c}/reviews">Reviews</a>

        <form method="post" action="/seller/logout">
            <button type="submit" class="secondary">Log out</button>
        </form>
    </nav>

    <main class="seller-main" id="content">
        <div class="page-heading">
            <h1>Sales statistics</h1>
            <p>Track your orders, revenue, packs sold, and customers.</p>
        </div>

        <section class="metrics" aria-label="Sales totals">
            <article class="metric">
                <span>Total orders</span>
                <strong>${totalOrders?c}</strong>
            </article>

            <article class="metric">
                <span>Total revenue</span>
                <strong>$${totalRevenue?string["0.00"]}</strong>
            </article>

            <article class="metric">
                <span>Packs sold</span>
                <strong>${packsSold?c}</strong>
            </article>

            <article class="metric">
                <span>Unique customers</span>
                <strong>${uniqueCustomers?c}</strong>
            </article>
        </section>

        <#if totalOrders == 0>
            <section class="panel">
                <h2>No sales yet</h2>
                <p>
                    These totals will update when customers
                    purchase packs from your shop.
                </p>

                <a class="action-link"
                   href="/seller/profile/${providerId?c}/listings">
                    Manage your listings
                </a>
            </section>
        </#if>
    </main>
</body>
</html>