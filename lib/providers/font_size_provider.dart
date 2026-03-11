import 'package:flutter_riverpod/flutter_riverpod.dart';

// This provider holds the current font size multiplier. 1.0 is the default size.
final fontSizeMultiplierProvider = StateProvider<double>((ref) {
  return 1.0;
});
