<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Profile | PokeVerse</title>
  <link rel="icon" type="image/png" href="/images/poke.png">
  <link rel="stylesheet" href="/css/base.css">
  <link rel="stylesheet" href="/css/auth.css">
</head>
<body>
  <header class="navbar">
    <a href="/customer/search" class="logo"><img src="/images/PokeVerse-logo.png" alt="PokeVerse Logo"></a>
    <nav><a href="/customer/search">Shop Cards</a><a href="/customer/cart">Cart</a><a href="/customer/profile">My Profile</a></nav>
    <div class="nav-buttons">
      <#if loggedIn?? && loggedIn>
        <form action="/customer/logout" method="post"><button class="login-btn" type="submit">Log Out</button></form>
      <#else>
        <a href="/customer/login" class="login-btn">Login</a>
        <a href="/register" class="signup-btn">Sign Up</a>
      </#if>
    </div>
  </header>
  <main class="auth-page">
    <section class="auth-card">
      <p class="auth-eyebrow">POKEVERSE CUSTOMER</p>
      <h1>My Account</h1>
      <#if error??><div class="auth-message auth-message--error" role="alert">${error}</div></#if>
      <#if success??><div class="auth-message auth-message--success" role="status">${success}</div></#if>
      <form class="auth-form" action="/customer/profile" method="post">
        <div class="form-group"><label for="profile-name">Full Name</label><input id="profile-name" name="name" type="text" maxlength="100" value="${name!''}" autocomplete="name" required></div>
        <div class="form-group"><label for="profile-email">Email</label><input id="profile-email" name="email" type="email" maxlength="254" value="${email!''}" autocomplete="email" required></div>
        <div class="form-group"><label for="profile-address">Shipping Address</label><input id="profile-address" name="shippingAddress" type="text" maxlength="255" value="${shippingAddress!''}" autocomplete="street-address"></div>
        <button class="auth-submit" type="submit">Save Profile Changes</button>
      </form>
      <p class="auth-switch"><a href="/customer/search">Back to shop</a></p>
    </section>
  </main>
  <footer><h3>PokeVerse</h3><p>Buy. Sell. Collect.</p><p>CSC 340 Software Engineering Project</p></footer>
</body>
</html>
