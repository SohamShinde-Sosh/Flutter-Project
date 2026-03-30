class NysaProduct {
  final String productName;
  final String productPrice;
  final String productWeight;
//  final int productID;
  final String productCategories;
  final String productType;
  final String imageUrl;
  final List<dynamic> relatedImageUrls;
  String? productId;

  NysaProduct({
    this.productId,
    required this.productName,
    required this.productPrice,
    required this.productWeight,
    //  required this.productID,
    required this.productCategories,
    required this.productType,
    required this.imageUrl,
    required this.relatedImageUrls,
  });

  Map<String, dynamic> toMap() {
    return {
      'productName': productName,
      'productPrice': productPrice,
      'productWeight': productWeight,
      //   'productID': productID,
      'productCategories': productCategories,
      'productType': productType,
      'imageUrl': imageUrl,
      'relatedImageUrls': relatedImageUrls.join(','),
    };
  }
}
