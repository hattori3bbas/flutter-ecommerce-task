import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../../data/services/api_service.dart';

class StoreBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ApiService>(ApiService(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true);
  }
}
