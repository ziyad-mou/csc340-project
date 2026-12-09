
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Create Account | PokeVerse</title>
  <link rel="icon" type="image/png" href="/images/poke.png">
  <link rel="stylesheet" href="/css/base.css">
  <link rel="stylesheet" href="/css/auth.css">
</head>
<body>
  <header class="navbar">
    <a href="/customer/search" class="logo">
      <img src="/images/PokeVerse-logo.png" alt="PokeVerse Logo">
    </a>

    <nav>
      <a href="/customer/search">Shop Cards</a>
      <a href="/customer/cart">Cart</a>
      <a href="/customer/profile">Account</a>
    </nav>

    <div class="nav-buttons">
      <#if loggedIn?? && loggedIn>
        <form action="/customer/logout" method="post">
          <button class="login-btn" type="submit">Log Out</button>
        </form>
      <#else>
        <a href="/customer/login" class="login-btn">Login</a>
        <a href="/register" class="signup-btn">Sign Up</a>
      </#if>
    </div>
  </header>

  <main class="auth-page">
    <section class="auth-card">

      <p class="auth-eyebrow">POKEVERSE CUSTOMER</p>

      <h1>Create Account</h1>

      <#if error??>
        <div class="auth-message auth-message--error" role="alert">
          ${error}
        </div>
      </#if>

      <#if success??>
        <div class="auth-message auth-message--success" role="status">
          ${success}
        </div>
      </#if>

      <p class="auth-description">
        Create an account to browse and save Pokémon cards.
      </p>

      <form class="auth-form" action="/register" method="post">

        <div class="form-group">
          <label for="reg-name">Full Name</label>
          <input
            id="reg-name"
            name="name"
            type="text"
            maxlength="100"
            value="${name!''}"
            autocomplete="name"
            required>
        </div>

        <div class="form-group">
          <label for="reg-email">Email</label>
          <input
            id="reg-email"
            name="email"
            type="email"
            maxlength="254"
            value="${email!''}"
            autocomplete="email"
            required>
        </div>

        <div class="form-group">
          <label for="reg-password">Password</label>
          <input
            id="reg-password"
            name="password"
            type="password"
            minlength="8"
            autocomplete="new-password"
            required>
        </div>

        <div class="form-group">
          <label for="reg-confirm">Confirm Password</label>
          <input
            id="reg-confirm"
            name="confirmPassword"
            type="password"
            minlength="8"
            autocomplete="new-password"
            required>
        </div>

        <button class="auth-submit" type="submit">
          Create Account
        </button>

      </form>

      <p class="auth-switch">
        Already registered?
        <a href="/customer/login">Log in</a>.
      </p>

    </section>
  </main>

  <footer>
    <h3>PokeVerse</h3>
    <p>Buy. Sell. Collect.</p>
    <p>CSC 340 Software Engineering Project</p>
  </footer>

</body>
</html>
