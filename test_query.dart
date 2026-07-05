import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';

void main() async {
  // Read env config to get URL and ANON KEY
  final envFile = File('.env.dev.json');
  if (!await envFile.exists()) {
    print('No env file');
    return;
  }
  
  final config = jsonDecode(await envFile.readAsString());
  final url = config['SUPABASE_URL'];
  final key = config['SUPABASE_PUBLISHABLE_KEY'];
  
  final uri = Uri.parse('$url/rest/v1/tasks?select=*,plots(*),users(*)');
  final response = await http.get(uri, headers: {
    'apikey': key,
    'Authorization': 'Bearer $key',
  });
  
  print('Status: ${response.statusCode}');
  print('Body: ${response.body}');
}
