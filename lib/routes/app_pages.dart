import 'package:get/get.dart';
import '../app/modules/home/bindings/home_binding.dart';
import '../app/modules/home/views/home_view.dart';
import '../app/modules/product_details/bindings/product_details_binding.dart';
import '../app/modules/product_details/views/product_details_view.dart';
import '../app/modules/cart/bindings/cart_binding.dart';
import '../app/modules/cart/views/cart_view.dart';
import '../app/modules/add_product/bindings/add_product_binding.dart';
import '../app/modules/add_product/views/add_product_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.home;

  static final routes = [
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.details,
      page: () => const ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: Routes.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.addProduct,
      page: () => const AddProductView(),
      binding: AddProductBinding(),
    ),
  ];
}
