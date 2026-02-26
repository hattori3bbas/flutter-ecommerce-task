import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/services/api_service.dart';
import '../../../../core/utils/ui_utils.dart';

class AddProductController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  var imageUrlPreview = ''.obs;
  var selectedCategory = ''.obs;
  var categories = <String>[].obs;

  var isSubmitting = false.obs;
  var isLoadingCategories = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  @override
  void onClose() {
    titleController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.onClose();
  }

  Future<void> fetchCategories() async {
    try {
      isLoadingCategories(true);
      var result = await _apiService.getCategories();
      categories.assignAll(result);
      if (categories.isNotEmpty) {
        selectedCategory.value = categories.first;
      }
    } catch (e) {
      UiUtils.showSnackbar(
        title: 'Error',
        message: 'Failed to load categories',
        isError: true,
      );
    } finally {
      isLoadingCategories(false);
    }
  }

  Future<void> submit() async {
    if (formKey.currentState!.validate()) {
      try {
        isSubmitting(true);
        final productData = {
          'title': titleController.text,
          'price': double.tryParse(priceController.text) ?? 0.0,
          'description': descriptionController.text,
          'image': imageController.text,
          'category': selectedCategory.value,
        };

        final newProductId = await _apiService.addProduct(productData);

        Get.defaultDialog(
          title: 'Success',
          middleText: 'Product created successfully with ID: $newProductId',
          textConfirm: 'OK',
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back(); // close dialog
            Get.back(); // go back to previous screen
          },
        );
      } catch (e) {
        UiUtils.showSnackbar(
          title: 'Error',
          message: 'Failed to add product: $e',
          isError: true,
        );
      } finally {
        isSubmitting(false);
      }
    }
  }
}
