import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../errors/failures.dart';

class ApiClient {
  final http.Client client;
  
  ApiClient({required this.client});
  
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final response = await client
          .get(Uri.parse('${AppConstants.baseUrl}$endpoint'))
          .timeout(Duration(milliseconds: AppConstants.connectionTimeout));
      
      return _handleResponse(response);
    } catch (e) {
      throw const NetworkFailure(AppConstants.networkError);
    }
  }
  
  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await client
          .post(
            Uri.parse('${AppConstants.baseUrl}$endpoint'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(data),
          )
          .timeout(Duration(milliseconds: AppConstants.connectionTimeout));
      
      return _handleResponse(response);
    } catch (e) {
      throw const NetworkFailure(AppConstants.networkError);
    }
  }
  
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw ServerFailure('Erreur ${response.statusCode}: ${response.body}');
    }
  }
} 