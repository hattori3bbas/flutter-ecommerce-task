import 'package:get/get.dart';
import '../../data/models/product_model.dart';
import '../../core/utils/ui_utils.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;

  double get totalPrice => cartItems.fold(
    0,
    (sum, item) => sum + (item.product.price * item.quantity),
  );

  void addToCart(ProductModel product) {
    var existingItem = cartItems.firstWhereOrNull(
      (item) => item.product.id == product.id,
    );
    if (existingItem != null) {
      existingItem.quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(CartItem(product: product));
    }
    UiUtils.showSnackbar(
      title: 'Success',
      message: '${product.title} added to cart',
    );
  }

  void increaseQuantity(CartItem item) {
    item.quantity++;
    cartItems.refresh();
  }

  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
    } else {
      removeFromCart(item);
    }
  }

  void removeFromCart(CartItem item) {
    cartItems.remove(item);
    UiUtils.showSnackbar(
      title: 'Removed',
      message: '${item.product.title} removed from cart',
    );
  }

  void clearCart() {
    cartItems.clear();
  }
}
