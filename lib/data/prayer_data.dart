// lib/data/prayer_data.dart

import '../models/prayer_model.dart';

/// ===================================================================
/// Yezewutir Tselot (Common Daily Prayers)
/// ===================================================================
final List<Prayer> yezewutirTselotPrayers = [
  Prayer(
    id: 'yezewutir_tselot_main',
    // FIX: Added 'category' field
    category: 'yezewutir_tselot',
    // FIX: Changed 'translations' list to 'content' map
    content: {
      'am': PrayerContent(
        title: 'የዘወትር ጸሎት',
        body: 'በስመ አብ ወወልድ ወመንፈስ ቅዱስ አሐዱ አምላክ። አሜን። አቡነ ዘበሰማያት... [Full prayer text here]',
      ),
      'en': PrayerContent(
        title: 'Common Daily Prayer',
        body: 'In the name of the Father, the Son, and the Holy Spirit, One God. Amen. Our Father who art in heaven... [Full prayer text here]',
      ),
    },
  ),
];

/// ===================================================================
/// Wudase Mariam Daily Prayers
/// ===================================================================
final List<Prayer> wudaseMariamPrayers = [
  // MONDAY
  Prayer(
    id: 'wudase_mariam_monday',
    category: 'wudase_mariam', // FIX
    content: { // FIX
      'am': PrayerContent(
        title: 'የሰኞ ውዳሴ ማርያም',
        body: 'በስመ አብ ወወልድ ወመንፈስ ቅዱስ አሐዱ አምላክ። ... [የሰኞ ጸሎት ሙሉ ይዘት እዚህ ይገባል]',
      ),
      'en': PrayerContent(
        title: 'Praise of Mary for Monday',
        body: 'In the name of the Father, the Son, and the Holy Spirit, One God. ... [Full Monday prayer text goes here]',
      ),
    },
  ),
  // TUESDAY
  Prayer(
    id: 'wudase_mariam_tuesday',
    category: 'wudase_mariam', // FIX
    content: { // FIX
      'am': PrayerContent(
          title: 'የማክሰኞ ውዳሴ ማርያም',
          body: '...' // Tuesday's Amharic prayer text
      ),
      'en': PrayerContent(
          title: 'Praise of Mary for Tuesday',
          body: '...' // Tuesday's English prayer text
      ),
    },
  ),
  // Add Wednesday, Thursday, Friday, Saturday, Sunday here...
];

/// ===================================================================
/// Anqetse Birhan Prayers
/// ===================================================================
final List<Prayer> anqetseBirhanPrayers = [
  Prayer(
    id: 'anqetse_birhan_part1',
    category: 'anqetse_birhan', // FIX
    content: { // FIX
      'am': PrayerContent(
          title: 'አንቀጸ ብርሃን ክፍል ፩',
          body: '...' // Anqetse Birhan Amharic text
      ),
      'en': PrayerContent(
          title: 'Anqetse Birhan Part 1',
          body: '...' // Anqetse Birhan English text
      ),
    },
  ),
];

/// ===================================================================
/// Yewedase Melakit Prayers
/// ===================================================================
final List<Prayer> yewedaseMelakitPrayers = [
  Prayer(
    id: 'yewedase_melakit_main',
    category: 'yewedase_melakit', // FIX
    content: { // FIX
      'gez': PrayerContent(
          title: 'ይዌድስዋ መላእክት',
          body: '...' // The Geez text for Yewedase Melakit
      ),
      'am': PrayerContent(
          title: 'ይዌድስዋ መላእክት (በአማርኛ)',
          body: '...' // The Amharic text for Yewedase Melakit
      ),
    },
  ),
];
