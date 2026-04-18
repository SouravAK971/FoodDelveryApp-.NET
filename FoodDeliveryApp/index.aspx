<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="FoodHouse.Index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script>
  window.addEventListener("pageshow", function (event) {
    if (event.persisted) {
      // Page restored from BFCache → force server check
      window.location.reload();
    }
  });
    </script>

    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/home-styles.css") %>" />
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>FoodHouse - Home</title>
</head>
<body>
    <form id="form1" runat="server">
<div class="home-wrap">
      <!-- =========================
         HEADER
         ========================= -->
      <header>
        <div class="header-inner">
          <div class="site-branding">
            <h1>FoodHouse</h1>
            <p class="tagline">Delicious food delivered fast</p>
          </div>
        </div>

        <nav
          aria-label="Main navigation"
          style="
            display: flex;
            align-items: center;
            justify-content: space-between;
            width: 100%;
            box-sizing: border-box;
            padding: 0 4px;
          "
        >
          <ul
            style="
              display: flex;
              gap: 1rem;
              list-style: none;
              margin: 0;
              padding: 0;
              align-items: center;
            "
          >
            <li><a href="index.aspx" style="color: #d9534f">Home</a></li>
            <li><a href="menu.aspx">Menu</a></li>
            <li><a href="cart.aspx">Cart</a></li>
          </ul>
          <a
           href="logout.aspx"
            id="logout"
            style="
              color: #d9534f;
              padding: 6px 14px;
              border-radius: 6px;
              font-weight: 600;
              text-decoration: none;
              display: inline-block;
            "
          >
            Logout
          </a>
        </nav>
      </header>

      <!-- MAIN -->
      <main>
        <section id="hero" aria-labelledby="hero-title" class="hero-inner">
          <h2 id="hero-title">Fast. Fresh. From our kitchen to your door.</h2>
          <p>
            Order tasty meals from a variety of cuisines — made with fresh
            ingredients.
          </p>

          <p>
            <a href="menu.html" class="btn-primary">Order Now...</a>
          </p>
        </section>

        <!-- POPULAR ITEMS -->

        <h2 id="popular-title">Popular Items</h2>
        <section id="popular-items" aria-labelledby="popular-title">
          <!-- 1. Margherita Pizza -->
          <article class="food-card" id="p1" aria-labelledby="pizza-m2-title">
            <img
              src="images/margherita-pizza.jpg"
              alt="Margherita Pizza"
              width="280"
            />
            <h4 id="p1">Margherita Pizza</h4>
            <p class="price">₹199</p>
            <p class="desc">
              A classic pizza with fresh mozzarella, tomatoes, and basil on a
              thin and crispy crust.
            </p>
            <p>

              <button
                type="button"
                class="add-to-cart"
                data-id="p1"
                data-name="Margherita Pizza"
                data-price="199"
              >
                Add to cart
              </button>
            </p>
          </article>

          <!-- 2. Mac & Cheese -->
          <article class="food-card" id="pa1" aria-labelledby="pasta-m1">
            <img
              src="images/mac-and-cheese.jpg"
              alt="Mac & Cheese"
              width="280"
            />
            <h4 id="pa1">Mac & Cheese</h4>
            <p class="price">₹300</p>
            <p class="desc">
              Creamy cheddar cheese mixed with perfectly cooked macaroni, topped
              with crispy breadcrumbs.
            </p>
            <p>
              
              <button
                type="button"
                class="add-to-cart"
                data-id="pa1"
                data-name="Mac & Cheese"
                data-price="300"
              >
                Add to cart
              </button>
            </p>
          </article>

          <!-- 3. Veggie Burger -->
          <article class="food-card" id="b1" aria-labelledby="burger-m5">
            <img
              src="images/veggie-burger.jpg"
              alt="Veggie Burger"
              width="280"
            />
            <h4 id="b1">Veggie Burger</h4>
            <p class="price">₹184</p>
            <p class="desc">
              A juicy veggie patty served on a whole grain bun with lettuce,
              tomato, and a tangy sauce.
            </p>
            <p>
              
              <button
                type="button"
                class="add-to-cart"
                data-id="b1"
                data-name="Veggie Burger"
                data-price="184"
              >
                Add to cart
              </button>
            </p>
          </article>

          <!-- 4. Sushi Roll Platter -->
          <article class="food-card" id="su1" aria-labelledby="sushi-m8">
            <img
              src="images/sushi-roll-platter.jpg"
              alt="Sushi Roll Platter"
              width="280"
            />
            <h4 id="su1">Sushi Roll Platter</h4>
            <p class="price">₹960</p>
            <p class="desc">
              An assortment of fresh sushi rolls including California, Spicy
              Tuna, and Eel Avocado.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="su1"
                data-name="Sushi Roll Platter"
                data-price="960"
              >
                Add to cart
              </button>
            </p>
          </article>

          <!-- 5. Chocolate Brownie -->
          <article class="food-card" id="de1" aria-labelledby="dessert-m15">
            <img
              src="images/chocolate-brownie.jpg"
              alt="Chocolate Brownie"
              width="280"
            />
            <h4 id="de1">Chocolate Brownie</h4>
            <p class="price">₹135</p>
            <p class="desc">
              A rich and fudgy brownie, topped with a scoop of vanilla ice cream
              and chocolate sauce.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="de1"
                data-name="Chocolate Brownie"
                data-price="135"
              >
                Add to cart
              </button>
            </p>
          </article>

          <!-- 6. Pancake Stack -->
          <article class="food-card" id="br1" aria-labelledby="breakfast-m12">
            <img
              src="images/pancake-stack.jpg"
              alt="Pancake Stack"
              width="280"
            />
            <h4 id="br1">Pancake Stack</h4>
            <p class="price">₹250</p>
            <p class="desc">
              Fluffy pancakes stacked high, drizzled with maple syrup and topped
              with fresh berries.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="br1"
                data-name="Pancake Stack"
                data-price="250"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- CATEGORY SHORTCUTS -->
        <nav aria-label="Quick categories" id="quick-categories">
          <h4>Browse by category</h4>
          <ul>
            <li><a href="menu.html#pizzas">Pizzas</a></li>
            <li><a href="menu.html#pasta">Pasta</a></li>
            <li><a href="menu.html#burgers">Burgers</a></li>
            <li><a href="menu.html#sushi">Sushi</a></li>
            <li><a href="menu.html#desserts">Desserts</a></li>
            <li><a href="menu.html#breakfast">Breakfast</a></li>
          </ul>
        </nav>

        <!-- VIEW FULL MENU button  -->
        <div class="view-full-menu">
          <p><a href="menu.html" class="btn-primary">View Full Menu</a></p>
        </div>
      </main>

      <!-- FOOTER -->
      <footer>
        <section aria-labelledby="contact-title">
          <h4 id="contact-title">Contact</h4>
          <p>Email: support@foodhouse.com</p>
          <p>Phone: +91 99999 99999</p>
        </section>

        <small>&copy; 2025 FoodHouse</small>
      </footer>
    </div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="Scripts/cart-store.js"></script>  
<script src="Scripts/cart-ui.js"></script>  
    </form>
</body>
</html>
