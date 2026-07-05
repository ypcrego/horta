import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';

void main() async {
  final envFile = File('.env.dev.json');
  final config = jsonDecode(await envFile.readAsString());
  final url = config['SUPABASE_URL'];
  final key = config['SUPABASE_PUBLISHABLE_KEY'];
  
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
  
  if (signInRes.statusCode != 200) return;
  final token = jsonDecode(signInRes.body)['access_token'];
  
  final res = await http.get(
    Uri.parse('$url/rest/v1/garden_members?select=garden_id,role,status,join_date,users!inner(id,name,email,phone,avatar_url,last_access)&garden_id=eq.11111111-1111-1111-1111-111111111111'),
    headers: {
      'apikey': key,
      'Authorization': 'Bearer $token',
    }
  );
  
  print('Members status: ${res.statusCode}');
  print('Members body: ${res.body}');
}
