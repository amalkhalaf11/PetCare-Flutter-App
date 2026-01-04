// views/product/ProductDetailsView.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/product.dart';
import 'package:pet_care_final1/services/chat_service.dart';
import 'package:pet_care_final1/services/product_service.dart';
import 'package:pet_care_final1/views/feature/chat/ChatScreen.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  bool showFullDetails = false;
  bool isLoading = false;
  Product product = Get.arguments;
  String errorMsg = '';

  Future<void> _getProduct() async {
    try {
      setState(() {
        isLoading = true;
        errorMsg = '';
      });
      final productId = product.id;
      product = await ProductService.getProduct(productId: productId!);
    } catch (e) {
      setState(() {
        errorMsg = "Failed to load product";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getProduct();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final imageWidth = screenWidth * 0.45;
    final imageHeight = imageWidth * 1.2;

    return Scaffold(
      backgroundColor: const Color(0xFFFAE39C),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMsg.isNotEmpty
                ? Center(child: Text(errorMsg))
                : Stack(
                    children: [
                      // المحتوى
                      Positioned.fill(
                        top: screenHeight * 0.22,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50),
                              topRight: Radius.circular(50),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.06,
                              vertical: screenHeight * 0.025,
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: imageHeight * 0.6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          product.name ?? "...",
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '${product.price ?? "..."} SYP',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    product.country ?? "No country",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        showFullDetails = !showFullDetails;
                                      });
                                    },
                                    child: Text(
                                      product.details == null
                                          ? "details"
                                          : (showFullDetails ||
                                                  product.details!.length <= 100
                                              ? product.details ?? "..."
                                              : '${product.details!.substring(0, 100)}... اقرأ المزيد'),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.1),
                                  Center(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        CircleAvatar(
                                          radius: 25,
                                          backgroundImage:
                                              product.logo != null &&
                                                      product.logo!.isNotEmpty
                                                  ? NetworkImage(product.logo!)
                                                  : null,
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          product.storeName ?? "...",
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                  Center(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF356974),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 40,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                      onPressed: () async {
                                        try {
                                          final convo = await ChatService
                                              .createConversation(
                                                  product.storeName!);

                                          final conversationId =
                                              convo["conversation_id"];

                                          Get.to(
                                            () => ChatScreen(
                                              conversationId: conversationId,
                                              otherUserName:
                                                  product.storeName ?? "...",
                                              otherUserPhoto:
                                                  product.logo ?? "",
                                            ),
                                          );
                                        } catch (e) {
                                          Get.snackbar(
                                            "Error",
                                            "Failed to start chat",
                                          );
                                        }
                                      },
                                      child: const Text('Chat Owner'),
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // صورة المنتج
                      Positioned(
                        top: screenHeight * 0.1,
                        left: (screenWidth - imageWidth) / 2,
                        right: (screenWidth - imageWidth) / 2,
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: product.photo == null ||
                                    product.photo!.isEmpty
                                ? const Icon(Icons.no_photography_outlined)
                                : Image.network(
                                    product.photo!,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}


