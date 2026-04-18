(function (window, $) {
  var STORAGE_KEY = 'cart_v1';
  var cart = loadFromStorage();

  function loadFromStorage() {
    try {
      var raw = localStorage.getItem(STORAGE_KEY);
      return raw ? JSON.parse(raw) : [];
    } catch (e) {
      console.warn('cart-store: corrupt data, resetting', e);
      return [];
    }
  }

  function saveToStorage() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(cart));
    } catch (e) {
      console.warn('cart-store: save failed', e);
    }
  }

  function triggerUpdate() {
    $(document).trigger('cart:updated', [cart.slice()]); // pass a copy
  }

  var api = {
    getAll: function () { return cart.slice(); }, // copy
    replaceAll: function (newCart) {
      cart = Array.isArray(newCart) ? newCart.slice() : [];
      saveToStorage();
      triggerUpdate();
    },
    addItem: function (item) {
      // item: { id, name, unitPrice, quantity? }
      var found = cart.find(function (i) { return i.id === item.id; });
      if (found) {
        found.quantity = (found.quantity || 0) + (item.quantity || 1);
      } else {
        cart.push({
          id: item.id,
          name: item.name,
          unitPrice: item.unitPrice,
          quantity: item.quantity || 1
        });
      }
      saveToStorage();
      triggerUpdate();
    },
    removeItem: function (id) {
      cart = cart.filter(function (i) { return i.id !== id; });
      saveToStorage();
      triggerUpdate();
    },
    updateQuantity: function (id, qty) {
      var it = cart.find(function (i) { return i.id === id; });
      if (!it) return;
      it.quantity = Math.max(1, qty);
      saveToStorage();
      triggerUpdate();
    },
    clear: function () {
      cart = [];
      saveToStorage();
      triggerUpdate();
    },
    isEmpty: function () { return cart.length === 0; },
    countItems: function () {
      return cart.reduce(function (s, it) { return s + (it.quantity || 0); }, 0);
    },
    _raw: function () { return cart; } // debug only
  };

  // Multi-tab sync
  window.addEventListener('storage', function (e) {
    if (e.key === STORAGE_KEY) {
      cart = loadFromStorage();
      triggerUpdate();
    }
  });

  window.cartStore = api;
})(window, jQuery);
