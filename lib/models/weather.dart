class Weather {
  final String cidade;
  final String pais;
  final double temperatura;
  final double sensacaoTermica;
  final double tempMin;
  final double tempMax;
  final int umidade;
  final double velocidadeVento;
  final String descricao;
  final String icone;

  Weather({
    required this.cidade,
    required this.pais,
    required this.temperatura,
    required this.sensacaoTermica,
    required this.tempMin,
    required this.tempMax,
    required this.umidade,
    required this.velocidadeVento,
    required this.descricao,
    required this.icone,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cidade: json['name'],
      pais: json['sys']['country'],
      temperatura: (json['main']['temp'] as num).toDouble(),
      sensacaoTermica: (json['main']['feels_like'] as num).toDouble(),
      tempMin: (json['main']['temp_min'] as num).toDouble(),
      tempMax: (json['main']['temp_max'] as num).toDouble(),
      umidade: json['main']['humidity'],
      velocidadeVento: (json['wind']['speed'] as num).toDouble(),
      descricao: json['weather'][0]['description'],
      icone: json['weather'][0]['icon'],
    );
  }
}