  import 'package:flutter/material.dart';
  import 'package:get/get.dart';

  class SelectDestinationController extends GetxController {
    final fromController = TextEditingController();
    final toController = TextEditingController();

    var suggestions = <String>[
      "1011 US Hwy 72 East, Athens AL 36511.",
      "Gilbert Ferry Road Se, Attalla",
      'Sparkvill Ave 111',
      'Upton St. 99',
    ].obs;

    var filteredSuggestions = <String>[].obs;

    void onSearchChanged(String query) {
      if (query.isEmpty) {
        filteredSuggestions.clear();
      } else {
        filteredSuggestions.value =
            suggestions.where((s) => s.contains(query)).toList();
      }
    }

    // ✅ هذه هي الدالة التي سببت الخطأ، ونضيفها الآن:
    void selectSuggestion(String suggestion) {
      toController.text = suggestion;
      filteredSuggestions.clear(); // إذا عندك فلترة
    }

    // دالة أخرى لتحديث To مباشرة (ممكن استخدامها إذا تحب)
    void updateTo(String value) {
      toController.text = value;
    }
  }
