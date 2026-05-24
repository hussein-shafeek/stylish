import 'package:stylish/features/shop/data/models/product_details_model.dart';

ProductDetailsModel getMockProductDetails() {
  return const ProductDetailsModel(
    id: 'p1',
    title: 'Nike Sneakers',
    subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
    description: 'Perhaps the most iconic sneaker of all-time, this original "Chicago"? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...',
    price: 1500,
    originalPrice: 2999,
    discountPercentage: '50% Off',
    rating: 4.5,
    reviewsCount: 56890,
    images: [
      'assets/images/image1.png',
      'assets/images/image2.png',
      'assets/images/image3.png',
      'assets/images/image4.png',
      'assets/images/image5.png',
    ],
    availableSizes: ['6 UK', '7 UK', '8 UK', '9 UK', '10 UK'],
  );
}
