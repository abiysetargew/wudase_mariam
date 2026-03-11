// lib/providers/prayer_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/models/prayer_model.dart';

// Import all your data source files
import 'package:wudase_mariam/data/yezewutir_data.dart';
import 'package:wudase_mariam/data/wudase_mariam_data.dart';
import 'package:wudase_mariam/data/yewedase_melakit_data.dart';
import 'package:wudase_mariam/data/anqetse_birhan_data.dart';


// --- PROVIDERS FOR EACH CATEGORY ---

final yezewutirTselotProvider = Provider<List<Prayer>>((ref) {
  return yezewutirPrayerData;
});

final wudaseMariamProvider = Provider<List<Prayer>>((ref) {
  return wudaseMariamPrayers;
});

final anqetseBirhanProvider = Provider<List<Prayer>>((ref) {
  return anqetseBirhanData;
});

final yewedaseMelakitProvider = Provider<List<Prayer>>((ref) {
  return yewedaseMelakitData;
});

// THE DUPLICATE LANGUAGE LOGIC HAS BEEN REMOVED FROM THIS FILE.
