import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

const defaultWellnessApiBaseUrl = String.fromEnvironment(
  'WELLNESS_API_BASE_URL',
  defaultValue: 'http://192.168.213.133:8000/api',
);

const _requestTimeout = Duration(seconds: 15);

class WellnessApiClient {
  static final WellnessApiClient _instance = WellnessApiClient._internal();

  factory WellnessApiClient({
    String? baseUrl,
    http.Client? httpClient,
  }) {
    return _instance;
  }

  WellnessApiClient._internal()
      : baseUrl = defaultWellnessApiBaseUrl,
        _httpClient = http.Client();

  final String baseUrl;
  final http.Client _httpClient;
  String? authToken;

  Future<bool> healthCheck() async {
    final response = await _get('/health');
    return response.statusCode == 200;
  }

  Future<void> createStressCheckIn({
    required int stressLevel,
    String studentName = 'Student',
    String? note,
  }) async {
    await _post('/stress-check-ins', {
      'student_name': studentName,
      'stress_level': stressLevel,
      'note': note,
    });
  }

  Future<void> createAppointment({
    required String visitType,
    required String slotTime,
    required String slotDetail,
    required int stressLevel,
    String studentName = 'Student',
    String? concern,
  }) async {
    await _post('/appointments', {
      'student_name': studentName,
      'visit_type': visitType,
      'slot_time': slotTime,
      'slot_detail': slotDetail,
      'concern': concern,
      'stress_level': stressLevel,
    });
  }

  Future<List<Map<String, dynamic>>> fetchAppointments() async {
    final response = await _get('/appointments');
    final decoded = _decodeJson(response);
    final items = decoded['data'] as List<dynamic>? ?? [];
    return items.map((e) => e as Map<String, dynamic>).toList();
  }

  Future<void> createEmergencyReport({
    required String incidentType,
    required int urgency,
    String studentName = 'Student',
    String? location,
    String? details,
  }) async {
    await _post('/emergency-reports', {
      'student_name': studentName,
      'incident_type': incidentType,
      'urgency': urgency,
      'location': location,
      'details': details,
    });
  }

  Future<http.Response> _get(String path) {
    return _send(() => _httpClient.get(_uri(path), headers: _headers));
  }

  Future<http.Response> _post(String path, Map<String, dynamic> body) async {
    final response = await _send(
      () => _httpClient.post(
        _uri(path),
        headers: _headers,
        body: jsonEncode(body),
      ),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw WellnessApiException(_responseErrorMessage(response));
    }

    return response;
  }


  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      return await request().timeout(_requestTimeout);
    } on TimeoutException {
      throw WellnessApiException(
        'Cannot connect to the Laravel server. Check your internet connection and API URL: $baseUrl',
      );
    } on http.ClientException catch (error) {
      throw WellnessApiException(
        'Cannot reach the Laravel server. Check your API URL and network. ${error.message}',
      );
    } catch (_) {
      throw const WellnessApiException(
        'Cannot connect to the Laravel server. Check your API URL and network.',
      );
    }
  }

  Map<String, dynamic> _decodeJson(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw WellnessApiException(_responseErrorMessage(response));
    }

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } on FormatException {
      throw const WellnessApiException(
        'Laravel returned an invalid response. Check that the API URL is correct and ends with /api.',
      );
    }

    throw const WellnessApiException(
      'Laravel returned an unexpected response. Please try again.',
    );
  }


  String _responseErrorMessage(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        final message = decoded['message'];
        if (message is String && message.trim().isNotEmpty) {
          return message;
        }

        final errors = decoded['errors'];
        if (errors is Map && errors.isNotEmpty) {
          final firstError = errors.values.first;
          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }
          return firstError.toString();
        }
      }
    } catch (_) {
      // The server did not return JSON, so fall back to the status code.
    }

    return 'Laravel API returned status ${response.statusCode}. Please try again.';
  }


  Uri _uri(String path) {
    final cleanBaseUrl = baseUrl.replaceFirst(RegExp(r'/+$'), '');
    final cleanPath = path.replaceFirst(RegExp(r'^/+'), '');

    return Uri.parse('$cleanBaseUrl/$cleanPath');
  }

  Future<bool> login(String email, String password) async {
    final response = await _post('/login', {
      'email': email,
      'password': password,
    });
    final decoded = _decodeJson(response);
    authToken = decoded['access_token'] as String?;
    return authToken != null;
  }

  Future<bool> register(
    String name,
    String email,
    String password, {
    String? studentId,
    String? course,
    String? yearLevel,
    String? contactNumber,
    String? address,
  }) async {
    final response = await _post('/register', {
      'name': name,
      'email': email,
      'password': password,
      if (studentId != null && studentId.isNotEmpty) 'student_id': studentId,
      if (course != null && course.isNotEmpty) 'course': course,
      if (yearLevel != null && yearLevel.isNotEmpty) 'year_level': yearLevel,
      if (contactNumber != null && contactNumber.isNotEmpty) 'contact_number': contactNumber,
      if (address != null && address.isNotEmpty) 'address': address,
    });
    final decoded = _decodeJson(response);
    authToken = decoded['access_token'] as String?;
    return authToken != null;
  }

  Future<Map<String, dynamic>> fetchUserProfile() async {
    final response = await _get('/user');
    return _decodeJson(response);
  }

  Future<Map<String, dynamic>> updateUserProfile(Map<String, dynamic> data) async {
    final response = await _send(
      () => _httpClient.put(
        _uri('/user'),
        headers: _headers,
        body: jsonEncode(data),
      ),
    );

    final decoded = _decodeJson(response);
    return decoded['user'] as Map<String, dynamic>;
  }

  void logout() {
    authToken = null;
  }

  Map<String, String> get _headers {
    final headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    if (authToken != null) {
      headers['Authorization'] = 'Bearer $authToken';
    }
    return headers;
  }
}

class WellnessApiException implements Exception {
  const WellnessApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
