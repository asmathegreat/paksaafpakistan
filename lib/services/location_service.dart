import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'package:flutter/foundation.dart'; // <--- Yeh import add karna zaroori hai

class LocationService {
  Future<Map<String, dynamic>> getCurrentLocation() async {
    try {
      final response = await http.get(Uri.parse('http://ip-api.com/json/'))
          .timeout(const Duration(seconds: 4));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint("Location service error: $e"); // Ab yeh error nahi dega
    }
    return {};
  }
}