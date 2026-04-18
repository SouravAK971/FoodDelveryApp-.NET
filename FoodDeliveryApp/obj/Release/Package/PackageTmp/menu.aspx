<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="FoodHouse.Menu" %>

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

        <link rel="stylesheet" href="<%= ResolveUrl("~/Content/menu-styles.css") %>"/>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>FoodHouse - Menu</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="home-wrap">
      <!-- HEADER -->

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
            <li><a href="index.aspx">Home</a></li>
            <li><a href="menu.aspx" style="color: #d9534f">Menu</a></li>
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

      <!-- MENU -->
      <main>
        <h2>Our Menu</h2>

        <!-- PIZZAS -->
        <section class="category" id="pizzas" aria-labelledby="pizzas-title">
          <h3 id="pizzas-title">Pizzas</h3>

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

          <article class="food-card" id="p2" aria-labelledby="pizza-california">
            <img
              src="images/california_pizza.jpg"
              alt="California Style Pizza"
              width="280"
            />
            <h4 id="p2">California Style Pizza</h4>
            <p class="price">₹249</p>
            <p class="desc">
              A vibrant, chef-inspired pizza topped with fresh seasonal
              vegetables, artisanal cheeses, and a drizzle of olive oil. Light,
              flavorful, and packed with California’s signature farm-fresh
              ingredients.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="p2"
                data-name="California Style Pizza"
                data-price="249"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="p3" aria-labelledby="pizza-greek">
            <img
              src="images/greek-pizza.jpg"
              alt="Greek Style Pizza"
              width="280"
            />
            <h4 id="p3">Greek Style Pizza</h4>
            <p class="price">₹189</p>
            <p class="desc">
              A Mediterranean classic featuring tangy feta cheese, olives,
              tomatoes, onions, and oregano on a crisp crust. Finished with a
              splash of olive oil for authentic Greek flavor.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="p3"
                data-name="Greek Style Pizza"
                data-price="189"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="p4" aria-labelledby="pizza-ny">
            <img
              src="images/new_york_style_pizza.jpg"
              alt="New York Style Pizza"
              width="280"
            />
            <h4 id="p4">New York Style Pizza</h4>
            <p class="price">₹399</p>
            <p class="desc">
              Large, foldable slices with a thin, crispy crust and a generous
              layer of mozzarella. Baked to perfection for that iconic New York
              street-pizza taste.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="p4"
                data-name="New York Style Pizza"
                data-price="399"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article
            class="food-card"
            id="p5"
            aria-labelledby="pizza-neapolitan-title"
          >
            <img
              src="images/neapolitan_pizza.jpg"
              alt="Neapolitan Pizza"
              width="280"
            />
            <h4 id="p5">Neapolitan Pizza</h4>
            <p class="price">₹399</p>
            <p class="desc">
              A traditional wood-fired pizza made with soft, airy dough, San
              Marzano tomatoes, fresh mozzarella, and basil. Light, simple, and
              bursting with authentic Italian flavor.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="p5"
                data-name="Neapolitan Pizza"
                data-price="399"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="p6" aria-labelledby="pizza-chicago">
            <img
              src="images/chicago-pizza.jpg"
              alt="Chicago Style Pizza"
              width="280"
            />
            <h4 id="p6">Chicago Style Pizza</h4>
            <p class="price">₹299</p>
            <p class="desc">
              A deep-dish classic loaded with layers of mozzarella, rich tomato
              sauce, and your favourite toppings baked into a buttery, thick
              crust. Hearty, cheesy, and incredibly satisfying.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="p6"
                data-name="Chicago Style Pizza"
                data-price="299"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- PASTA -->
        <section class="category" id="pasta" aria-labelledby="pasta-title">
          <h3 id="pasta-title">Pasta & Risotto</h3>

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

          <article class="food-card" id="pa2" aria-labelledby="pasta-m4">
            <img
              src="images/spaghetti-carbonara.jpg"
              alt="Spaghetti Carbonara"
              width="280"
            />
            <h4 id="pa2">Spaghetti Carbonara</h4>
            <p class="price">₹725</p>
            <p class="desc">
              Al dente spaghetti with a creamy sauce made from egg yolk,
              pecorino cheese, pancetta, and pepper.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="pa2"
                data-name="Spaghetti Carbonara"
                data-price="725"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="pa3" aria-labelledby="pasta-m17">
            <img
              src="images/mushroom-risotto.jpg"
              alt="Mushroom Risotto"
              width="280"
            />
            <h4 id="pa3">Mushroom Risotto</h4>
            <p class="price">₹550</p>
            <p class="desc">
              Creamy Arborio rice cooked with a medley of wild mushrooms and
              finished with parmesan.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="pa3"
                data-name="Mushroom Risotto"
                data-price="550"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- SALADS -->
        <section class="category" id="salads" aria-labelledby="salads-title">
          <h3 id="salads-title">Salads</h3>

          <article class="food-card" id="s1" aria-labelledby="salad-m3">
            <img src="images/caesar-salad.jpg" alt="Caesar Salad" width="280" />
            <h4 id="s1">Caesar Salad</h4>
            <p class="price">₹250</p>
            <p class="desc">
              Romaine lettuce tossed in Caesar dressing, topped with croutons
              and parmesan shavings.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="s1"
                data-name="Caesar Salad"
                data-price="250"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="s2" aria-labelledby="salad-greek">
            <img src="images/greek-salad.jpg" alt="Greek Salad" width="280" />
            <h4 id="s2">Greek Salad</h4>
            <p class="price">₹179</p>
            <p class="desc">
              Fresh cucumbers, tomatoes, olives, onions, and feta tossed in
              olive oil and oregano for a light Mediterranean flavor.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="s2"
                data-name="Greek Salad"
                data-price="179"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- BURGERS -->
        <section class="category" id="burgers" aria-labelledby="burgers-title">
          <h3 id="burgers-title">Burgers</h3>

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

          <article class="food-card" id="b2" aria-labelledby="burger-cheese">
            <img
              src="images/cheese-burger.png"
              alt="Cheese Burger"
              width="280"
            />
            <h4 id="b2">Cheese Burger</h4>
            <p class="price">₹174</p>
            <p class="desc">
              A classic beef patty topped with melted cheese, fresh lettuce,
              tomato, and house sauce on a toasted bun.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="b2"
                data-name="Cheese Burger"
                data-price="174"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="b3" aria-labelledby="burger-turkey">
            <img
              src="images/turkey-burger.png"
              alt="Turkey Burger"
              width="280"
            />
            <h4 id="b3">Turkey Burger</h4>
            <p class="price">₹299</p>
            <p class="desc">
              A lean and juicy turkey patty with lettuce, tomato, and a light
              herb mayo on a soft toasted bun.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="b3"
                data-name="Turkey Burger"
                data-price="299"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- SANDWICHES -->
        <section
          class="category"
          id="sandwiches"
          aria-labelledby="sandwiches-title"
        >
          <h3 id="sandwiches-title">Sandwiches</h3>

          <article class="food-card" id="san1" aria-labelledby="sandwich-m6">
            <img
              src="images/grilled-chicken-sandwich.jpg"
              alt="Grilled Chicken Sandwich"
              width="280"
            />
            <h4 id="san1">Grilled Chicken Sandwich</h4>
            <p class="price">₹210</p>
            <p class="desc">
              Tender grilled chicken breast with avocado, bacon, lettuce, and
              honey mustard on a toasted bun.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="san1"
                data-name="Grilled Chicken Sandwich"
                data-price="210"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="san2" aria-labelledby="sandwich-aloo">
            <img
              src="images/Aloo-Sandwich.png"
              alt="Aloo Sandwich"
              width="280"
            />
            <h4 id="san2">Aloo Sandwich</h4>
            <p class="price">₹99</p>
            <p class="desc">
              Toasted bread filled with spiced mashed potatoes, onions, and
              herbs for a warm, comforting bite.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="san2"
                data-name="Aloo Sandwich"
                data-price="99"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article
            class="food-card"
            id="san3"
            aria-labelledby="sandwich-paneer"
          >
            <img
              src="images/Paneer-Sandwich.png"
              alt="Paneer Sandwich"
              width="280"
            />
            <h4 id="san3">Paneer Sandwich</h4>
            <p class="price">₹105</p>
            <p class="desc">
              Grilled sandwich stuffed with soft paneer cubes, veggies, and a
              flavorful masala seasoning.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="san3"
                data-name="Paneer Sandwich"
                data-price="105"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- STEAKS -->
        <section class="category" id="steaks" aria-labelledby="steaks-title">
          <h3 id="steaks-title">Steaks</h3>

          <article class="food-card" id="st1" aria-labelledby="steak">
            <img src="images/steak-frites.jpg" alt="Steak Frites" width="280" />
            <h4 id="st1">Steak Frites</h4>
            <p class="price">₹999</p>
            <p class="desc">
              Succulent steak cooked to your preference, served with crispy
              golden fries and herb butter.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="st1"
                data-name="Steak Frites"
                data-price="999"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- SUSHI -->
        <section class="category" id="sushi" aria-labelledby="sushi-title">
          <h3 id="sushi-title">Sushi</h3>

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

          <article class="food-card" id="su2" aria-labelledby="sushi-uramaki">
            <img src="images/uramaki-sushi.jpg" alt="Uramaki Sushi" width="280" />
            <h4 id="su2">Uramaki Sushi</h4>
            <p class="price">₹395</p>
            <p class="desc">
              Inside-out sushi roll filled with fresh fish and vegetables,
              wrapped in rice and topped with sesame or roe for added flavor.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="su2"
                data-name="Uramaki Sushi"
                data-price="395"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- CURRIES -->
        <section class="category" id="curries" aria-labelledby="curries-title">
          <h3 id="curries-title">Curries</h3>

          <article class="food-card" id="c1" aria-labelledby="curry-m9">
            <img
              src="images/chicken-curry.jpg"
              alt="Chicken Curry"
              width="280"
            />
            <h4 id="c1">Chicken Curry</h4>
            <p class="price">₹150</p>
            <p class="desc">
              Tender pieces of chicken simmered in a rich and aromatic curry
              sauce, served with basmati rice.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="c1"
                data-name="Chicken Curry"
                data-price="150"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="c2" aria-labelledby="curry-tikka">
            <img src="images/Tikka-Masala.png" alt="Tikka Masala" width="280" />
            <h4 id="c2">Tikka Masala</h4>
            <p class="price">₹220</p>
            <p class="desc">
              Tender marinated pieces cooked in a rich, creamy tomato gravy with
              aromatic spices.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="c2"
                data-name="Tikka Masala"
                data-price="220"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- VEGAN -->
        <section class="category" id="vegan" aria-labelledby="vegan-title">
          <h3 id="vegan-title">Vegan & Plant-Based</h3>

          <article class="food-card" id="v1" aria-labelledby="vegan-m10">
            <img
              src="images/vegan-buddha-bowl.jpg"
              alt="Vegan Buddha Bowl"
              width="280"
            />
            <h4 id="v1">Vegan Buddha Bowl</h4>
            <p class="price">₹320</p>
            <p class="desc">
              A hearty bowl filled with quinoa, roasted veggies, avocado, and a
              tahini dressing.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="v1"
                data-name="Vegan Buddha Bowl"
                data-price="320"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- SEAFOOD -->
        <section class="category" id="seafood" aria-labelledby="seafood-title">
          <h3 id="seafood-title">Seafood</h3>

          <article class="food-card" id="sea1" aria-labelledby="seafood-m11">
            <img
              src="images/seafood-paella.jpg"
              alt="Seafood Paella"
              width="280"
            />
            <h4 id="sea1">Seafood Paella</h4>
            <p class="price">₹899</p>
            <p class="desc">
              A Spanish delicacy filled with saffron-infused rice, shrimp,
              mussels, and chorizo.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="sea1"
                data-name="Seafood Paella"
                data-price="899"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- BREAKFAST -->
        <section
          class="category"
          id="breakfast"
          aria-labelledby="breakfast-title"
        >
          <h3 id="breakfast-title">Breakfast</h3>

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

          <article
            class="food-card"
            id="br2"
            aria-labelledby="breakfast-french"
          >
            <img
              src="images/french-toast-recipe.jpg"
              alt="French Toast"
              width="280"
            />
            <h4 id="br2">French Toast</h4>
            <p class="price">₹120</p>
            <p class="desc">
              Thick slices of bread soaked in a sweet egg mixture, grilled
              golden and served with syrup and fresh fruits.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="br2"
                data-name="French Toast"
                data-price="120"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- RAMEN -->
        <section class="category" id="ramen" aria-labelledby="ramen-title">
          <h3 id="ramen-title">Ramen</h3>

          <article class="food-card" id="r1" aria-labelledby="ramen-m13">
            <img src="images/miso-ramen.jpg" alt="Miso Ramen" width="280" />
            <h4 id="r1">Miso Ramen</h4>
            <p class="price">₹217</p>
            <p class="desc">
              A warming bowl of ramen with miso broth, tender pork, soft-boiled
              egg, and green onions.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="r1"
                data-name="Miso Ramen"
                data-price="217"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- TACOS -->
        <section class="category" id="tacos" aria-labelledby="tacos-title">
          <h3 id="tacos-title">Tacos</h3>

          <article class="food-card" id="tac1" aria-labelledby="tacos-m14-beef">
            <img src="images/beef-tacos.jpg" alt="Beef Tacos" width="280" />
            <h4 id="tac1">Beef Tacos</h4>
            <p class="price">₹300</p>
            <p class="desc">
              Three soft tortillas filled with seasoned beef, fresh salsa,
              cheese, and sour cream.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="tac1"
                data-name="Beef Tacos"
                data-price="300"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article
            class="food-card"
            id="tac2"
            aria-labelledby="tacos-m14-chicken"
          >
            <img
              src="images/Chicken-Tacos.jpg"
              alt="Chicken Tacos"
              width="280"
            />
            <h4 id="tac2">Chicken Tacos</h4>
            <p class="price">₹119</p>
            <p class="desc">
              Soft tortillas filled with seasoned chicken, fresh salsa, lettuce,
              and a drizzle of creamy sauce.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="tac2"
                data-name="Chicken Tacos"
                data-price="119"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- DESSERTS -->
        <section
          class="category"
          id="desserts"
          aria-labelledby="desserts-title"
        >
          <h3 id="desserts-title">Desserts</h3>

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

          <article class="food-card" id="de2" aria-labelledby="de2">
            <img
              src="images/lemon-cheesecake.jpg"
              alt="Lemon Cheesecake"
              width="280"
            />
            <h4 id="de2">Lemon Cheesecake</h4>
            <p class="price">₹120</p>
            <p class="desc">
              A creamy cheesecake with a tangy lemon flavor, served on a crumbly
              biscuit base.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="de2"
                data-name="Lemon Cheesecake"
                data-price="120"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="de3" aria-labelledby="dessert-sundae">
            <img
              src="images/Ice-Cream-Sundae.jpg"
              alt="Ice Cream Sundae"
              width="280"
            />
            <h4 id="de3">Ice Cream Sundae</h4>
            <p class="price">₹180</p>
            <p class="desc">
              Creamy vanilla ice cream topped with chocolate sauce, nuts, and a
              cherry.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="de3"
                data-name="Ice Cream Sundae"
                data-price="180"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- SOUPS -->
        <section class="category" id="soups" aria-labelledby="soups-title">
          <h3 id="soups-title">Soups</h3>

          <article class="food-card" id="so1" aria-labelledby="soup-m16">
            <img
              src="images/lobster-bisque.jpg"
              alt="Lobster Bisque"
              width="280"
            />
            <h4 id="so1">Lobster Bisque</h4>
            <p class="price">₹250</p>
            <p class="desc">
              A creamy soup made from lobster stock, aromatic vegetables, and a
              touch of brandy.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="so1"
                data-name="Lobster Bisque"
                data-price="250"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="so2" aria-labelledby="soup-tomato">
            <img src="images/Tomato-Soup.jpg" alt="Tomato Soup" width="280" />
            <h4 id="so2">Tomato Soup</h4>
            <p class="price">₹130</p>
            <p class="desc">
              A smooth and comforting soup made from ripe tomatoes, herbs, and a
              hint of cream.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="so2"
                data-name="Tomato Soup"
                data-price="130"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- MAINS / ENTREES -->
        <section class="category" id="mains" aria-labelledby="mains-title">
          <h3 id="mains-title">Mains & Entrees</h3>

          <article class="food-card" id="ma1" aria-labelledby="mains-m18">
            <img
              src="images/eggplant-parmesan.jpg"
              alt="Eggplant Parmesan"
              width="280"
            />
            <h4 id="ma1">Eggplant Parmesan</h4>
            <p class="price">₹350</p>
            <p class="desc">
              Layers of breaded eggplant, marinara sauce, and melted mozzarella
              and parmesan cheeses.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="ma1"
                data-name="Eggplant Parmesan"
                data-price="350"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>

        <!-- WRAPS -->
        <section class="category" id="wraps" aria-labelledby="wraps-title">
          <h3 id="wraps-title">Wraps</h3>

          <article class="food-card" id="w1" aria-labelledby="wrap-m20-falafel">
            <img src="images/falafel-wrap.jpg" alt="Falafel Wrap" width="280" />
            <h4 id="w1">Falafel Wrap</h4>
            <p class="price">₹239</p>
            <p class="desc">
              Crispy falafels wrapped in a warm pita with lettuce, tomatoes, and
              a tahini sauce.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="w1"
                data-name="Falafel Wrap"
                data-price="239"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="w2" aria-labelledby="wrap-chicken">
            <img
              src="images/chicken-wraps.jpg"
              alt="Chicken Wrap"
              width="280"
            />
            <h4 id="w2">Chicken Wrap</h4>
            <p class="price">₹220</p>
            <p class="desc">
              Grilled chicken, lettuce, tomato, and mayo wrapped in a soft
              tortilla for a light, tasty meal.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="w2"
                data-name="Chicken Wrap"
                data-price="220"
              >
                Add to cart
              </button>
            </p>
          </article>

          <article class="food-card" id="w3" aria-labelledby="wrap-hummus">
            <img
              src="images/Veggie-Hummus-Wrap.png"
              alt="Veg Hummus Wrap"
              width="280"
            />
            <h4 id="w3">Veg Hummus Wrap</h4>
            <p class="price">₹220</p>
            <p class="desc">
              Soft tortilla filled with hummus, fresh veggies, and herbs for a
              light and refreshing bite.
            </p>
            <p>
              <button
                type="button"
                class="add-to-cart"
                data-id="w3"
                data-name="Veg Hummus Wrap"
                data-price="220"
              >
                Add to cart
              </button>
            </p>
          </article>
        </section>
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
