import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';

void main() async {
  final envFile = File('.env.dev.json');
  final config = jsonDecode(await envFile.readAsString());
  final url = config['SUPABASE_URL'];
  final key = config['SUPABASE_PUBLISHABLE_KEY'];
  
  // 1. Sign in
  final signInRes = await http.post(
    Uri.parse('$url/auth/v1/token?grant_type=password'),
    headers: {
      'apikey': key,
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'email': 'coordenador@horta.org',
      'password': '123456',
    })
  );
  
  if (signInRes.statusCode != 200) {
    print('Failed to sign in: ${signInRes.body}');
    return;
  }
  
  final token = jsonDecode(signInRes.body)['access_token'];
  
  // 2. Fetch tasks
  final tasksRes = await http.get(
    Uri.parse('$url/rest/v1/tasks?select=*,plots(*),users(*)'),
    headers: {
      'apikey': key,
      'Authorization': 'Bearer $token',
    }
  );
  
  print('Tasks fetch status: ${tasksRes.statusCode}');
  print('Tasks body: ${tasksRes.body}');
}
