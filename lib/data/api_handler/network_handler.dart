import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NetworkHandler {
  static final client = http.Client();
  
  static Future<http.Response> get({required String endPoint , bool isAuthToken = false ,Map<String, dynamic> ? body, }) async {
    final headers = await _buildAuthHeaders(isAuthToken);
    return await client.get(Uri.parse(endPoint) , headers: headers
     
    ); 
  }

  static Future<http.Response> post({required String endPoint,required Map<String, dynamic> body, bool isAuthToken = false}) async {
    final headers = await _buildAuthHeaders(isAuthToken);
    return await client.post(Uri.parse(endPoint) , headers: headers ,body: jsonEncode(body)); 
  }

  static Future<http.Response> patch({required String endPoint,required Map<String, dynamic> body, bool isAuthToken = false}) async {
    final headers = await _buildAuthHeaders(isAuthToken);
    return await client.patch(Uri.parse(endPoint) , headers: headers ,body: jsonEncode(body)); 
  }

  static Future<http.Response> put({required String endPoint,required Map<String, dynamic> body, bool isAuthToken = false}) async {
     final headers = await _buildAuthHeaders(isAuthToken);
    return await client.put(Uri.parse(endPoint) , headers: headers,body: jsonEncode(body)); 
  }

  static Future<http.Response> delete({required String endPoint, bool isAuthToken = false}) async {
    final headers = await _buildAuthHeaders(isAuthToken);
    return await client.delete(Uri.parse(endPoint) , headers: headers);
  }
  
  static Future<http.Response> multipartRequest({required String endPoint,required Map<String, dynamic> body, bool isAuthToken = false}) async {
    final headers = await _buildAuthHeaders(isAuthToken);
    return await client.patch(Uri.parse(endPoint) , headers: headers ,body: jsonEncode(body)); 
  }


  static Future<Map<String, String>> _buildAuthHeaders(bool isAuthToken) async { 
    final headers = {
      "Content-Type": "application/json",
      "Connection": "keep-alive",
      "accept" : "application/json"
    };

    if(isAuthToken){
      SharedPreferences prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token != null) {
          headers["Authorization"] = 'Bearer $token';
        }

    }
    return headers;
  }
}