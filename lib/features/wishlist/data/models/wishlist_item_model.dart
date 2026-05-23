class WishlistItemModel {
  final String id;
  final String title;
  final String description;
  final int price;
  final double rating;
  final int reviewsCount;
  final String imagePath;
  final bool isLiked;

  const WishlistItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.imagePath,
    this.isLiked = true,
  });

  WishlistItemModel copyWith({
    String? id,
    String? title,
    String? description,
    int? price,
    double? rating,
    int? reviewsCount,
    String? imagePath,
    bool? isLiked,
  }) {
    return WishlistItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      imagePath: imagePath ?? this.imagePath,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
