import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/services/api_service.dart';
import '../../../../core/utils/ui_utils.dart';

class HomeController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  var isLoadingProducts = true.obs;
  var isLoadingCategories = true.obs;

  var products = <ProductModel>[].obs;
  var categories = <String>[].obs;

  var selectedCategory = 'All'.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();
  }

  Future<void> fetchCategories() async {
    try {
      isLoadingCategories(true);
      var result = await _apiService.getCategories();
      categories.assignAll(['All', ...result]);
    } catch (e) {
      UiUtils.showSnackbar(
        title: 'Error',
        message: 'Failed to load categories: $e',
        isError: true,
      );
    } finally {
      isLoadingCategories(false);
    }
  }

  Future<void> fetchProducts() async {
    try {
      isLoadingProducts(true);
      errorMessage('');
      List<ProductModel> result;
      if (selectedCategory.value == 'All') {
        result = await _apiService.getProducts();
      } else {
        result = await _apiService.getProductsByCategory(
          selectedCategory.value,
        );
      }
      products.assignAll(result);
    } catch (e) {
      errorMessage('Failed to load products: \n$e');
    } finally {
      isLoadingProducts(false);
    }
  }

  void filterByCategory(String category) {
    if (selectedCategory.value == category) return;
    selectedCategory.value = category;
    fetchProducts();
  }
}
