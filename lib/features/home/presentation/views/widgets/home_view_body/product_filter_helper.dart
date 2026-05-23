List<Map<String, dynamic>> filterAndSortProducts({
  required List<Map<String, dynamic>> products,
  required String searchQuery,
  required String sortOption,
  required String selectedPriceRange,
  required double selectedMinRating,
}) {
  List<Map<String, dynamic>> list = List.from(products);
  if (searchQuery.isNotEmpty) {
    final query = searchQuery.toLowerCase();
    list = list.where((p) =>
        p['title'].toString().toLowerCase().contains(query) ||
        p['description'].toString().toLowerCase().contains(query)).toList();
  }
  if (selectedPriceRange == 'under_1000') {
    list = list.where((p) => (p['price'] as int) < 1000).toList();
  } else if (selectedPriceRange == '1000_2000') {
    list = list.where((p) => (p['price'] as int) >= 1000 && (p['price'] as int) <= 2000).toList();
  } else if (selectedPriceRange == 'over_2000') {
    list = list.where((p) => (p['price'] as int) > 2000).toList();
  }
  if (selectedMinRating > 0.0) {
    list = list.where((p) => (p['rating'] as double) >= selectedMinRating).toList();
  }
  if (sortOption == 'price_asc') {
    list.sort((a, b) => (a['price'] as int).compareTo(b['price'] as int));
  } else if (sortOption == 'price_desc') {
    list.sort((a, b) => (b['price'] as int).compareTo(a['price'] as int));
  } else if (sortOption == 'rating_desc') {
    list.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));
  }
  return list;
}
