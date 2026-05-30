import 'package:flutter/material.dart';
import '../models/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather clima;

  const WeatherCard({super.key, required this.clima});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366f1), Color(0xFF8b5cf6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    '${clima.cidade}, ${clima.pais}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Image.network(
                    'https://openweathermap.org/img/wn/${clima.icone}@2x.png',
                    width: 80,
                    height: 80,
                  ),
                  Text(
                    '${clima.temperatura.toStringAsFixed(1)}°C',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    clima.descricao.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _infoCard(Icons.thermostat, 'Sensação', '${clima.sensacaoTermica.toStringAsFixed(1)}°C'),
                const SizedBox(width: 12),
                _infoCard(Icons.water_drop, 'Umidade', '${clima.umidade}%'),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _infoCard(Icons.arrow_downward, 'Mín', '${clima.tempMin.toStringAsFixed(1)}°C'),
                const SizedBox(width: 12),
                _infoCard(Icons.arrow_upward, 'Máx', '${clima.tempMax.toStringAsFixed(1)}°C'),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: _infoCard(Icons.air, 'Vento', '${clima.velocidadeVento} m/s'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(IconData icone, String label, String valor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icone, color: const Color(0xFF6366f1), size: 20),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
                Text(valor, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}