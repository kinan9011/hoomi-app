// ignore_for_file: avoid_print  -- CLI script, stdout is its output.
import 'dart:convert';
import 'package:dio/dio.dart';

void main() async {
  try {
    final dio = Dio();
    final response = await dio.get(
      'http://localhost:8080/api/v1/printing/external/filaments',
    );
    print(jsonEncode(response.data));
  } catch (e) {
    print("Error: $e");
  }
}
