import 'review_model.dart';

class ProductModel {
  final String id;
  final String imageUrl;
  final String brandName;
  final String productName;
  final int price;
  final double rating;
  final List<String> features;
  final String recommendationReason;
  final String purchaseUrl;
  final List<ReviewModel> reviews;
  final String targetFitType;

  ProductModel({
    required this.id,
    required this.imageUrl,
    required this.brandName,
    required this.productName,
    required this.price,
    required this.rating,
    required this.features,
    required this.recommendationReason,
    required this.purchaseUrl,
    required this.reviews,
    required this.targetFitType,
  });
}
