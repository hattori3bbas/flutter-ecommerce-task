import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../../../controllers/cart_controller.dart';

class ProductDetailsController extends GetxController {
  late ProductModel product;
  final CartController cartController = Get.find<CartController>();

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as ProductModel;
  }

  void addToCart() {
    cartController.addToCart(product);
  }
}
