import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/property.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  Future<List<Property>> getProperties({String? category, String? city}) async {
    var url = '$baseUrl/properties?';
    if (category != null) url += 'category=$category&';
    if (city != null) url += 'city=$city';
    
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['data'] as List).map((p) => Property.fromJson(p)).toList();
    }
    throw Exception('Failed to load properties');
  }

  Future<Property> getPropertyById(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/properties/$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Property.fromJson(data['data']);
    }
    throw Exception('Failed to load property');
  }

  Future<List<String>> getCities() async {
    final response = await http.get(Uri.parse('$baseUrl/properties/cities'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return List<String>.from(data['data']);
    }
    return [];
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Login failed');
  }

  Future<Map<String, dynamic>> register(Map<String, String> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    if (response.statusCode == 201) {
      return json.decode(response.body);
    }
    throw Exception('Registration failed');
  }
}
