import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants.dart';
import '../models/complaint.dart';

class ApiService {
  final String _baseUrl = AppConstants.apiBaseUrl;
  final _storage = const FlutterSecureStorage();

  // ----- Auth Methods -----

  Future<void> loginWithGoogle(String idToken) async {
    final uri = Uri.parse('$_baseUrl/api/auth/google');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id_token': idToken}),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Google login failed: ${response.body}');
    }

    final body = jsonDecode(response.body);
    if (body['success'] != true || body['token'] == null) {
      throw Exception('Invalid response from backend for Google Login');
    }

    final String token = body['token'];
    await _storage.write(key: 'jwt', value: token);
  }

  Future<void> logout() async {
    await _storage.delete(key: 'jwt');
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'jwt');
  }

  // ----- Complaint API Methods -----

  Future<String> submitComplaint({
    required File imageFile,
    required String category,
    required String description,
    required double latitude,
    required double longitude,
    String address = '',
  }) async {
    final token = await getToken();
    final uri = Uri.parse('$_baseUrl/api/citizen/complaints');
    final request = http.MultipartRequest('POST', uri);

    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );
    request.fields['category'] = category;
    request.fields['description'] = description;
    request.fields['latitude'] = latitude.toString();
    request.fields['longitude'] = longitude.toString();
    request.fields['address'] = address;

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to submit complaint: ${response.body}');
    }

    final body = jsonDecode(response.body);
    if (body['success'] != true) {
      throw Exception(body['message'] ?? 'Failed to submit complaint');
    }

    return body['complaint_id'] ?? body['message'] ?? 'Complaint submitted';
  }

  Future<List<Complaint>> getMyComplaints() async {
    final token = await getToken();
    final uri = Uri.parse('$_baseUrl/api/citizen/complaints/my');
    
    final headers = {
      'Content-Type': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.get(uri, headers: headers);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch complaints: ${response.body}');
    }

    final body = jsonDecode(response.body);
    if (body['success'] != true) {
      throw Exception(body['message'] ?? 'Failed to fetch complaints');
    }

    final List data = body['data'] ?? [];
    return data.map((json) => Complaint.fromJson(json)).toList();
  }

  Future<Complaint> getComplaintDetails(String complaintId) async {
    final token = await getToken();
    final uri = Uri.parse('$_baseUrl/api/citizen/complaints/$complaintId');
    
    final headers = {
      'Content-Type': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.get(uri, headers: headers);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch complaint details: ${response.body}');
    }

    final body = jsonDecode(response.body);
    if (body['success'] != true) {
      throw Exception(body['message'] ?? 'Failed to fetch complaint details');
    }

    return Complaint.fromJson(body['data']);
  }
}
