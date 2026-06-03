/// Mock data for checkout items in shopping bag.
/// Will be replaced with real API data when backend is integrated.
const List<Map<String, dynamic>> mockCheckoutItems = [
  {
    'imagePath': 'assets/images/image1.png',
    'title': 'Women\'s Casual Wear',
    'variations': ['Black', 'Red'],
    'rating': 4.8,
    'price': 34.00,
    'originalPrice': 64.00,
    'discount': '33%Off',
  },
  {
    'imagePath': 'assets/images/image2.png',
    'title': 'Men\'s Jacket',
    'variations': ['Green', 'Grey'],
    'rating': 4.7,
    'price': 45.00,
    'originalPrice': 67.00,
    'discount': '20%Off',
  },
];

const Map<String, dynamic> mockCheckoutSummary = {
  'orderAmount': 7000.00,
  'shippingFee': 30.00,
  'totalAmount': 7030.00,
};
