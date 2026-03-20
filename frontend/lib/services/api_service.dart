import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/attendance_model.dart';

class ApiService {
  final String baseUrl = "https://marianne-plectognathic-untyrannically.ngrok-free.dev/api"; 

  Future<void> sendAttendance(Attendance data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/attendance/checkin'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data.toJson()),
    );
    if (response.statusCode != 200) throw Exception("Error: ${response.body}");
  }
}