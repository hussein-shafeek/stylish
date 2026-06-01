import 'package:flutter/material.dart';

/// A global ValueNotifier that holds the current profile image path.
/// null = use the default asset image.
/// Non-null = use the picked file path from the gallery.
final profileImageNotifier = ValueNotifier<String?>(null);
