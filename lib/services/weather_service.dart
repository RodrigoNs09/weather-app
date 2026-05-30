import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  static const String _apiKey = 'e199cdc88326c14e32c93412e040ed93';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<Weather> buscarClimaPorCidade(String cidade) async {
    final url = Uri.parse(
      '$_baseUrl/weather?q=$cidade&appid=$_apiKey&units=metric&lang=pt_br',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw Exception('Cidade não encontrada');
    } else {
      throw Exception('Erro ao buscar clima');
    }
  }
}