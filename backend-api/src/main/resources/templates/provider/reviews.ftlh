<#ftl output_format="HTML" auto_esc=true>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buyer reviews | PokeVerse</title>
    <link rel="stylesheet" href="/css/base.css">
    <link rel="stylesheet" href="/css/provider.css">
</head>
<body>
    <nav class="seller-nav" aria-label="Seller navigation">
        <a href="/">Home</a>
        <a href="/seller/profile/${providerId?c}">My shop</a>
        <a href="/seller/profile/${providerId?c}/listings">Inventory</a>
        <a href="/seller/profile/${providerId?c}/statistics">Statistics</a>
        <a href="/seller/profile/${providerId?c}/reviews"
           aria-current="page">Reviews</a>

        <form method="post" action="/seller/logout">
            <button type="submit" class="secondary">Log out</button>
        </form>
    </nav>

    <main class="seller-main" id="content">
        <div class="page-heading">
            <h1>Buyer reviews</h1>
            <p>Read feedback and respond to your buyers.</p>
        </div>

        <#if notice??>
            <p id="notice" role="status">${notice}</p>
        </#if>

        <#if error??>
            <p role="alert">${error}</p>
        </#if>

        <#if reviews?has_content>
            <#list reviews as review>
                <#assign hasReply = (review.sellerReply())??>

                <section class="panel review">
                    <div class="review-header">
                        <h2>
                            ${packNames[review.cardListingId()?c]!"Pack listing"}
                        </h2>

                        <span class="stars">
                            ${(review.rating())!"?"}/5
                        </span>
                    </div>

                    <p>${(review.comment())!""}</p>

                    <#if (review.sellerReply())?has_content>
                        <h3>Your reply</h3>
                        <p class="reply">${review.sellerReply()}</p>
                    </#if>

                    <form method="post"
                          action="/seller/profile/${providerId?c}/reviews/${review.id()?c}/reply">

                        <label for="reply-${review.id()?c}">
                            ${hasReply?then("Edit your reply", "Write a reply")}
                        </label>

                        <textarea id="reply-${review.id()?c}"
                                  name="sellerReply"
                                  rows="3"
                                  maxlength="2000"
                                  required><#if draftReviewId?? && draftReviewId == review.id()>${draftReply!""}<#else>${(review.sellerReply())!""}</#if></textarea>

                        <div class="button-row">
                            <button type="submit">
                                ${hasReply?then("Update reply", "Post reply")}
                            </button>
                        </div>
                    </form>
                </section>
            </#list>
        <#else>
            <section class="panel">
                <h2>No buyer reviews yet</h2>
                <p>
                    Reviews for your packs will appear here
                    after buyers submit them.
                </p>
            </section>
        </#if>
    </main>
</body>
</html>