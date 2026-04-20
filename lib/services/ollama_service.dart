// lib/services/ollama_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class OllamaService {
  static const String _baseUrl = 'http://10.10.30.181:11435';

  static Future<bool> isOllamaRunning() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/api/tags'))
          .timeout(const Duration(seconds: 3));
      print('Ollama status: ${response.statusCode}');
      return response.statusCode == 200;
    } catch (e) {
      print('Ollama connection error: $e');
      print('Выполните: adb reverse tcp:11434 tcp:11434');
      return false;
    }
  }

  static Future<List<String>> getModels() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/api/tags'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> models = data['models'];
        return models.map((model) => model['name'] as String).toList();
      }
      return [];
    } catch (e) {
      print('Error getting models: $e');
      return [];
    }
  }

  static Future<String> sendMessage({
    required String message,
    required String model,
  }) async {
    try {
      print('Sending message to Ollama...');

      final response = await http
          .post(
            Uri.parse('$_baseUrl/api/generate'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'model': model,
              'prompt': message,
              'stream': false,
              'options': {'temperature': 0.7},
              'system':
                  'Ты помощник по проекту "Фисташки" - приложение для заметок и дневника. '
                  'Отвечай на русском языке кратко и по делу.',
            }),
          )
          .timeout(const Duration(seconds: 90));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Response received successfully');
        return data['response'] as String;
      } else {
        return 'Ошибка: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      print('Error: $e');
      return '❌ Ошибка подключения к Ollama\n\n'
          'Проверьте:\n'
          '1. Выполнили: adb reverse tcp:11434 tcp:11434\n'
          '2. Ollama запущен: ollama serve\n'
          '3. Телефон подключен по USB\n\n'
          'Текущая модель: $model';
    }
  }
}
