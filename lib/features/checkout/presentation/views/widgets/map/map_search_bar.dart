import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapSearchBar extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final bool isSearching;
  final List<dynamic> searchResults;
  final ValueChanged<dynamic> onResultSelected;

  const MapSearchBar({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.isSearching,
    required this.searchResults,
    required this.onResultSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 16.h,
      left: 16.w,
      right: 16.w,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search for area, street...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: onClearSearch,
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),
          if (isSearching)
            Container(
              margin: EdgeInsets.only(top: 8.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFFF83758)),
              ),
            ),
          if (searchResults.isNotEmpty)
            Container(
              margin: EdgeInsets.only(top: 8.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 300.h),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemCount: searchResults.length,
                  separatorBuilder: (context, index) =>
                      Divider(height: 1, color: Colors.grey[200]),
                  itemBuilder: (context, index) {
                    final result = searchResults[index];

                    // Extract main name and subtitle like Google Maps
                    final addressDetails =
                        result['address'] as Map<String, dynamic>?;
                    String mainText = result['name']?.toString() ?? '';
                    if (mainText.isEmpty && addressDetails != null) {
                      mainText = addressDetails['city'] ??
                          addressDetails['town'] ??
                          addressDetails['village'] ??
                          addressDetails['state'] ??
                          '';
                    }
                    if (mainText.isEmpty) {
                      mainText = (result['display_name']?.toString() ?? '')
                          .split(',')[0];
                    }

                    String subText = result['display_name']?.toString() ?? '';
                    if (subText.startsWith('$mainText, ')) {
                      subText = subText.replaceFirst('$mainText, ', '');
                    }

                    return ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF83758).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.location_on,
                          color: const Color(0xFFF83758),
                          size: 20.w,
                        ),
                      ),
                      title: Text(
                        mainText,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        subText,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => onResultSelected(result),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
