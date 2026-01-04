import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/Post_controller.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  final postController = Get.find<PostController>();
  final commonTextStyle = const TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w600,
    fontSize: 18,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Image.asset(
                      'assets/images/back.jpg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  const Text(
                    'Create a Post',
                    style: TextStyle(
                      fontSize: 17,
                      color: Color.fromARGB(179, 80, 77, 77),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/blackdoctor.png',
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 10),
                      Image.asset(
                        'assets/images/alerts_image.png',
                        width: 20,
                        height: 20,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Title", style: commonTextStyle),
                      TextFormField(
                        controller: _titleController,
                        maxLength: 100,
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter a title'
                            : null,
                      ),
                      const SizedBox(height: 24),
                      Text("Description", style: commonTextStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: 'Your text ...',
                          hintStyle: const TextStyle(color: Colors.grey),
                          contentPadding: const EdgeInsets.all(12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter a description'
                            : null,
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 70),
                        child: Obx(() {
                          if (postController.isLoading.isTrue) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return Center(
                            child: ElevatedButton(
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  ///
                                  await postController.addDoctorPost(
                                      _titleController.text,
                                      _descriptionController.text);
                                  Get.back();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 250, 227, 156),
                                elevation: 6,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 80, vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                shadowColor: Colors.grey.withOpacity(0.5),
                              ),
                              child: const Text(
                                'Add',
                                style: TextStyle(
                                  fontFamily: 'Quicksand',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          );
                        }),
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
