class ProductDetailsModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final int price;
  final int originalPrice;
  final String discountPercentage;
  final double rating;
  final int reviewsCount;
  final List<String> images;
  final List<String> availableSizes;

  const ProductDetailsModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.discountPercentage,
    required this.rating,
    required this.reviewsCount,
    required this.images,
    required this.availableSizes,
  });
}
