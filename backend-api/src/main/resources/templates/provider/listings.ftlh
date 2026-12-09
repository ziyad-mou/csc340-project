<#ftl output_format="HTML" auto_esc=true>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Seller inventory | PokeVerse</title>
    <link rel="stylesheet" href="/css/base.css">
    <link rel="stylesheet" href="/css/provider.css">
</head>
<body>
    <main class="seller-main" id="content">
        <div class="page-heading">
            <h1>Seller inventory</h1>

            <div class="button-row">
                <a class="button secondary"
                   href="/seller/profile/${providerId?c}">
                    Back to seller profile
                </a>

                <a class="button"
                   href="/seller/profile/${providerId?c}/listings/new">
                    New listing
                </a>
            </div>
        </div>

        <#if notice??>
            <p id="notice" role="status">${notice}</p>
        </#if>

        <#if error??>
            <p role="alert">${error}</p>
        </#if>

        <section class="panel" aria-label="Pack listings">
            <#if listings?has_content>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th scope="col">Pack name</th>
                                <th scope="col">Description</th>
                                <th scope="col">Price</th>
                                <th scope="col">Stock</th>
                                <th scope="col">Availability</th>
                                <th scope="col">Actions</th>
                            </tr>
                        </thead>

                        <tbody>
                            <#list listings as listing>
                                <tr>
                                    <td>${listing.name!""}</td>
                                    <td>${listing.description!""}</td>

                                    <td>
                                        <#if listing.price??>
                                            ${listing.price?string.currency}
                                        <#else>
                                            —
                                        </#if>
                                    </td>

                                    <td>${listing.stock!"—"}</td>

                                    <td>
                                        <#if !(listing.stock??)>
                                            Unknown
                                        <#elseif listing.stock gt 0>
                                            <span class="badge">
                                                In stock
                                            </span>
                                        <#else>
                                            <span class="badge out">
                                                Out of stock
                                            </span>
                                        </#if>
                                    </td>

                                    <td>
                                        <a class="button secondary"
                                           href="/seller/profile/${providerId?c}/listings/${listing.id?c}/edit">
                                            Edit
                                        </a>

                                        <form method="post"
                                              action="/seller/profile/${providerId?c}/listings/${listing.id?c}/delete"
                                              onsubmit="return confirm('Remove this pack listing?')">
                                            <button type="submit"
                                                    class="danger">
                                                Remove
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </#list>
                        </tbody>
                    </table>
                </div>
            <#else>
                <p>No pack listings yet.</p>
            </#if>
        </section>
    </main>
</body>
</html>