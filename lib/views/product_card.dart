import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/product_card_controller.dart';
import 'package:pet_care_final1/models/product.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/loader.dart';
import 'package:pet_care_final1/views/widgets/make_store/add_product_photo.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool showDeleteButton;
  final Color? customCardColor;
  final bool isCompact;
  final bool showUpdatePhotoPage;

  final ProductCardController controller = Get.put(ProductCardController());

  ProductCard({
    required this.product,
    this.showDeleteButton = false,
    this.customCardColor,
    this.isCompact = false,
    this.showUpdatePhotoPage = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = customCardColor ?? theme.cardColor;

    final textColor =
        ThemeData.estimateBrightnessForColor(cardColor) == Brightness.dark
            ? Colors.white
            : Colors.black;

    return GestureDetector(
      onDoubleTap: () {
        Get.to(() => AddProductPhoto(productId: product.id!));
      },
      onTap: () => Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product),
      onLongPress: showDeleteButton
          ? () {
              HapticFeedback.vibrate();

              Get.dialog(
                AlertDialog(
                  title: const Text('Delete Product'),
                  content: Text(
                      'Are you sure you want to delete "${product.name}"?'),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () async {
                        Get.back();
                        LoadingOverlay.show(context);
                        await controller.deleteProduct(product.id!);
                        LoadingOverlay.cancel();
                      },
                      child: const Text(
                        'Delete',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            }
          : null,
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 3,
        margin: const EdgeInsets.all(6),
        child: SizedBox(
          height: 200, // قللنا شوية لتجنب overflow
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // صورة المنتج
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(15)),
                child: product.photo!.isNotEmpty
                    ? Image.network(
                        product.photo!,
                        height: 120, // قللنا ارتفاع الصورة
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 120,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.image, size: 50),
                        ),
                      ),
              ),

              // محتوى النصوص
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          product.name!,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${product.price!.toStringAsFixed(2)} SYP',
                        style: const TextStyle(
                          color: Color.fromARGB(255, 243, 240, 240), // يظهر على لون الكارد
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}







