import 'package:flutter/material.dart';
import 'app.dart';
import 'services/auth_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final authService = AuthService();
  runApp(App(authService: authService));
}
