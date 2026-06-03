import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'dart:async';

import 'package:stylish/features/checkout/presentation/views/widgets/map/map_search_bar.dart';
import 'package:stylish/features/checkout/presentation/views/widgets/map/map_bottom_address_card.dart';

class MapAddressPickerView extends StatefulWidget {
  const MapAddressPickerView({super.key});

  @override
  State<MapAddressPickerView> createState() => _MapAddressPickerViewState();
}

class _MapAddressPickerViewState extends State<MapAddressPickerView> {
  LatLng _currentPosition = const LatLng(51.5074, -0.1278); // Default to London
  LatLng? _selectedPosition;
  String _address = 'Fetching your location...';
  final MapController _mapController = MapController();

  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _searchResults = [];
  bool _isSearching = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    setState(() {
      _address = 'Locating you...';
    });

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _setDefaultLocation('Location services are disabled.');
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _setDefaultLocation('Location permissions are denied.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _setDefaultLocation('Location permissions are permanently denied.');
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      
      if (mounted) {
        setState(() {
          _currentPosition = LatLng(position.latitude, position.longitude);
          _selectedPosition = _currentPosition;
        });
        
        _mapController.move(_currentPosition, 16.0);
        _getAddressFromLatLng(_currentPosition);
      }
    } catch (e) {
      _setDefaultLocation('Could not fetch location.');
    }
  }

  void _setDefaultLocation(String message) {
    if (mounted) {
      setState(() {
        _address = message;
      });
      _getAddressFromLatLng(_currentPosition);
    }
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      setState(() {
        _address = 'Resolving address...';
      });
      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        if (mounted) {
          setState(() {
            _address = '${place.street}, ${place.subLocality}, ${place.locality}, ${place.country}';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _address = 'Address not found for this location.';
        });
      }
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        _searchPlaces(query);
      } else {
        setState(() {
          _searchResults = [];
        });
      }
    });
  }

  Future<void> _searchPlaces(String query) async {
    setState(() {
      _isSearching = true;
    });
    try {
      final response = await Dio().get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': query,
          'format': 'json',
          'addressdetails': 1,
          'limit': 5,
        },
        options: Options(
          headers: {
            'User-Agent': 'stylish_ecommerce_app', // Required by Nominatim
            'Accept-Language': 'ar,en', // Prioritize Arabic results if user types in Arabic
          },
        ),
      );
      if (response.statusCode == 200) {
        setState(() {
          _searchResults = response.data;
          _isSearching = false;
        });
      }
    } catch (e) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
    }
  }

  void _onResultSelected(dynamic result) {
    FocusScope.of(context).unfocus();
    final lat = double.parse(result['lat'].toString());
    final lon = double.parse(result['lon'].toString());
    final newPosition = LatLng(lat, lon);
    
    setState(() {
      _currentPosition = newPosition;
      _selectedPosition = newPosition;
      _address = result['display_name'] ?? 'Selected Location';
      _searchResults = [];
      _searchController.clear();
    });
    
    _mapController.move(newPosition, 16.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Location', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20.w),
          onPressed: () => context.pop(),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentPosition,
              initialZoom: 15.0,
              onTap: (tapPosition, point) {
                FocusScope.of(context).unfocus();
                setState(() {
                  _searchResults = [];
                  _selectedPosition = point;
                });
                _getAddressFromLatLng(point);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.stylish',
              ),
              if (_selectedPosition != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _selectedPosition!,
                      width: 80,
                      height: 80,
                      child: const Icon(
                        Icons.location_on,
                        color: Color(0xFFF83758),
                        size: 40,
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Search Bar Overlay
          MapSearchBar(
            searchController: _searchController,
            onSearchChanged: _onSearchChanged,
            onClearSearch: () {
              _searchController.clear();
              setState(() {
                _searchResults = [];
              });
            },
            isSearching: _isSearching,
            searchResults: _searchResults,
            onResultSelected: _onResultSelected,
          ),

          // Bottom Address Card
          MapBottomAddressCard(
            address: _address,
            onConfirm: () => context.pop(_address),
          ),
          
          Positioned(
            bottom: 180.h,
            right: 16.w,
            child: FloatingActionButton(
              backgroundColor: Colors.white,
              onPressed: _determinePosition,
              child: const Icon(Icons.my_location, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
