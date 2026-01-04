//
//
//
class CreateStoreRequest {
  ///
  final String storeName;

  ///
  CreateStoreRequest({required this.storeName});

  ///
  Map<String, dynamic> toJson() {
    return {'store_name': storeName};
  }
}
