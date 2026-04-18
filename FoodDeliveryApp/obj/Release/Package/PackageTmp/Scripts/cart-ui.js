// cart-ui.js
// Handles add-to-cart clicks, cart table rendering, badge updates and checkout button state
(function ($) {
  // util
  function formatCurrency(n) {
    return "₹" + Number(n || 0).toFixed(2);
  }

  // Render badge
  function updateBadge() {
    // var $badge = $("#cart-count");
    // if ($badge.length === 0) return;
    // $badge.text(window.cartStore.countItems());
    // $badge.addClass("cart-bump");
    // setTimeout(function () {
    //   $badge.removeClass("cart-bump");
    // }, 300);
  }

  // Render cart table (cart.html)
  function renderCartTable() {
    var $tbody = $(".cart-table tbody");
    var $totalCell = $(".total-value");
    if ($tbody.length === 0 || $totalCell.length === 0) return;

    $tbody.empty();
    var total = 0;
    var items = window.cartStore.getAll();

    items.forEach(function (it, idx) {
      var subtotal = (it.unitPrice || 0) * (it.quantity || 0);
      total += subtotal;

      var $tr = $("<tr>").attr("data-item-id", it.id);

      var $nameTd = $('<td class="cart-item">').append(
        $('<span class="item-name">').text(it.name)
      );
      var $qtyInput = $(
        '<input type="number" min="1" class="cart-qty-input" />'
      ).val(it.quantity);
      var $qtyTd = $('<td class="cart-qty">').append($qtyInput);
      var $priceTd = $('<td class="cart-price">').text(
        formatCurrency(it.unitPrice)
      );
      var $subTd = $('<td class="cart-subtotal">').text(
        formatCurrency(subtotal)
      );
      var $actionsTd = $('<td class="cart-actions">').append(
        $('<button type="button" class="remove-item">')
          .attr("data-id", it.id)
          .text("Remove")
      );

      $tr.append($nameTd, $qtyTd, $priceTd, $subTd, $actionsTd);
      $tbody.append($tr);
    });

    $totalCell.text(formatCurrency(total));
  }

  // Update checkout button (enabled/disabled)
  function updateCheckoutButtonState() {
    var $btn = $(".btn-checkout");
    if ($btn.length === 0) return;
    var empty = window.cartStore.isEmpty();
    if ($btn.is("button, input")) {
      $btn
        .prop("disabled", empty)
        .toggleClass("disabled", empty)
        .attr("aria-disabled", empty ? "true" : "false");
      if (empty) $btn.attr("tabindex", "-1");
      else $btn.removeAttr("tabindex");
    } else {
      $btn
        .data("disabled", empty)
        .toggleClass("disabled", empty)
        .attr("aria-disabled", empty ? "true" : "false");
    }
  }

  // init and event handlers
  $(function () {
    // initial render
    updateBadge();
    renderCartTable();
    updateCheckoutButtonState();

    // Listen for cart changes
    $(document).on("cart:updated", function (ev, newCart) {
      updateBadge();
      renderCartTable();
      updateCheckoutButtonState();
    });

    // Delegated: add to cart buttons (class .add-to-cart with data-id, data-name, data-price)
    $(document).on("click", ".add-to-cart", function (e) {
      e.preventDefault();
      var $btn = $(this);
      var id = $btn.data("id");
      var name = $btn.data("name");
      var price = parseFloat($btn.data("price")) || 0;
      if (!id) return;

      // disable briefly for feedback
      $btn.prop("disabled", true);
      var oldText = $btn.text();
      $btn.text("Added ✔");

      window.cartStore.addItem({
        id: id,
        name: name,
        unitPrice: price,
        quantity: 1,
      });

      setTimeout(function () {
        $btn.prop("disabled", false).text(oldText);
      }, 700);
    });

    // Delegated: remove item
    $(document).on("click", ".remove-item", function (e) {
      e.preventDefault();
      var id = $(this).data("id") || $(this).closest("tr").attr("data-item-id");
      if (!id) return;
      window.cartStore.removeItem(id);
    });

    // Delegated: change quantity
    $(document).on("input", ".cart-qty-input", function (e) {
      var $input = $(this);
      var $tr = $input.closest("tr");
      var id = $tr.attr("data-item-id");
      var qty = parseInt($input.val(), 10);
      if (!id || isNaN(qty) || qty < 1) return;
      window.cartStore.updateQuantity(id, qty);
    });

    // Checkout click: respect disabled state
$(document).on("click", ".btn-checkout", function (e) {
  var $t = $(this);

  // prevent click if disabled
  if ($t.prop("disabled") || $t.data("disabled")) {
    e.preventDefault();
    return false;
  }

  // redirect to checkout page
  window.location.href = "checkout.aspx";
});


    // pageshow (back/forward cache)
    window.addEventListener("pageshow", function () {
      // re-sync from storage
      // cart-store already listens for storage events; trigger UI update as safety
      $(document).trigger("cart:updated", [window.cartStore.getAll()]);
    });
  });
})(jQuery);
