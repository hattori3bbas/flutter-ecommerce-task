import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: Obx(() {
        if (controller.isSubmitting.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                SizedBox(height: 16.h),
                Text(
                  'Submitting product...',
                  style: Get.textTheme.titleMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImagePreview()
                    .animate()
                    .fade(duration: 400.ms)
                    .slideY(begin: 0.1),
                SizedBox(height: 32.h),
                Text(
                      'Product Details',
                      style: Get.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    )
                    .animate(delay: 100.ms)
                    .fade(duration: 400.ms)
                    .slideY(begin: 0.1),
                SizedBox(height: 24.h),
                _buildFormFields()
                    .animate(delay: 200.ms)
                    .fade(duration: 400.ms)
                    .slideY(begin: 0.1),
                SizedBox(height: 48.h),
                ElevatedButton(
                      onPressed: controller.submit,
                      child: const Text('Submit Product'),
                    )
                    .animate(delay: 300.ms)
                    .fade(duration: 400.ms)
                    .slideY(begin: 0.1),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildImagePreview() {
    return Obx(() {
      final url = controller.imageUrlPreview.value;
      final isValidUrl = Uri.tryParse(url)?.isAbsolute ?? false;

      return Container(
        height: 250.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: isValidUrl
              ? Border.all(color: Colors.transparent)
              : Border.all(
                  color: Colors.grey.shade300,
                  width: 2.w,
                  style: BorderStyle.solid,
                ),
        ),
        clipBehavior: Clip.antiAlias,
        child: isValidUrl
            ? CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                errorWidget: (context, error, stackTrace) =>
                    _buildPlaceholder(),
              )
            : _buildPlaceholder(),
      );
    });
  }

  Widget _buildPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FaIcon(
          FontAwesomeIcons.image,
          size: 48.sp,
          color: Colors.grey.shade400,
        ),
        SizedBox(height: 16.h),
        Text(
          'Image Preview',
          style: Get.textTheme.titleMedium?.copyWith(
            color: Colors.grey.shade500,
          ),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller.titleController,
          decoration: const InputDecoration(
            labelText: 'Title',
            hintText: 'Enter product title',
          ),
          validator: (value) =>
              value == null || value.isEmpty ? 'Please enter a title' : null,
        ),
        SizedBox(height: 20.h),

        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller.priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Price',
                  hintText: '0.00',
                  prefixText: '\$ ',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a price';
                  }
                  if (double.tryParse(value) == null) return 'Invalid number';
                  return null;
                },
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Obx(() {
                if (controller.isLoadingCategories.value) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade200,
                    highlightColor: Colors.white,
                    child: Container(
                      height: 56.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                  );
                }
                return DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: controller.selectedCategory.value.isEmpty
                      ? null
                      : controller.selectedCategory.value,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: controller.categories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(
                        category.capitalizeFirst ?? category,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      controller.selectedCategory.value = newValue;
                    }
                  },
                );
              }),
            ),
          ],
        ),
        SizedBox(height: 20.h),

        TextFormField(
          controller: controller.imageController,
          keyboardType: TextInputType.url,
          onChanged: (val) {
            controller.imageUrlPreview.value = val;
          },
          decoration: const InputDecoration(
            labelText: 'Image URL',
            hintText: 'https://example.com/image.png',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter an image URL';
            }
            if (!Uri.parse(value).isAbsolute) return 'Please enter a valid URL';
            return null;
          },
        ),
        SizedBox(height: 20.h),

        TextFormField(
          controller: controller.descriptionController,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Description',
            hintText: 'Enter product description',
          ),
          validator: (value) => value == null || value.isEmpty
              ? 'Please enter a description'
              : null,
        ),
      ],
    );
  }
}
