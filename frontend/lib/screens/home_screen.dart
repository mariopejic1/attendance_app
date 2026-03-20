import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/api_service.dart';
import '../models/attendance_model.dart';

class HomeScreen extends StatelessWidget {
  final String firstName;
  final String lastName;
  // 1. Konstruktor ne smije imati 'const' ispred sebe
  HomeScreen({super.key, required this.firstName, required this.lastName}); 

  // 2. Budući da ApiService nije konstanta, ovo onemogućuje const konstruktor
  final ApiService _api = ApiService();

  Future<void> _handleCheckIn(BuildContext context) async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      // Dodatna provjera ako je korisnik trajno odbio pristup
      if (permission == LocationPermission.deniedForever) {
        throw Exception("Lokacija je trajno onemogućena u postavkama mobitela.");
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high
      );

      await _api.sendAttendance(Attendance(
        firstName: firstName, 
        lastName: lastName,
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: DateTime.now(),
      ));

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Uspješno prijavljeni!"), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Greška: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AttendanceApp")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, size: 80, color: Colors.blue),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => _handleCheckIn(context),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text("PRIJAVI DOLAZAK", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}