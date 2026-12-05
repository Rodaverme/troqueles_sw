import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:elite_barber_shop/data/demo_data.dart';

class EstadisticasScreen extends StatelessWidget {
  const EstadisticasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalIngresos = DemoDataProvider.getTotalIncome();
    final citasCompletadas = DemoDataProvider.getCompletedAppointments();
    final promedioXCita = citasCompletadas > 0 ? totalIngresos / citasCompletadas : 0;
    final barberCount = DemoDataProvider.barbers.length;
    final clienteCount = DemoDataProvider.clients.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('📊 Estadísticas'),
        centerTitle: true,
        backgroundColor: Colors.purple[600],
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.grey[100]!, Colors.purple[50]!],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resumen General',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 16),

              // Grid de estadísticas principales
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _buildStatCard(
                    title: 'Ingresos Totales',
                    value: '\$${(totalIngresos / 1000).toStringAsFixed(1)}K',
                    icon: Icons.attach_money,
                    color: Colors.green,
                    bgColor: Colors.green[50],
                  ),
                  _buildStatCard(
                    title: 'Citas Realizadas',
                    value: citasCompletadas.toString(),
                    icon: Icons.event_available,
                    color: Colors.blue,
                    bgColor: Colors.blue[50],
                  ),
                  _buildStatCard(
                    title: 'Barberos Activos',
                    value: barberCount.toString(),
                    icon: Icons.people,
                    color: Colors.orange,
                    bgColor: Colors.orange[50],
                  ),
                  _buildStatCard(
                    title: 'Clientes Registrados',
                    value: clienteCount.toString(),
                    icon: Icons.person_add,
                    color: Colors.red,
                    bgColor: Colors.red[50],
                  ),
                  _buildStatCard(
                    title: 'Promedio por Cita',
                    value: '\$${promedioXCita.toStringAsFixed(0)}',
                    icon: Icons.trending_up,
                    color: Colors.teal,
                    bgColor: Colors.teal[50],
                  ),
                  _buildStatCard(
                    title: 'Tasa de Ocupación',
                    value: '87%',
                    icon: Icons.show_chart,
                    color: Colors.indigo,
                    bgColor: Colors.indigo[50],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Gráfica circular - Distribución de citas por barbero
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Distribución de Citas por Barbero',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 300,
                      child: PieChart(
                        PieChartData(
                          sections: [
                            PieChartSectionData(
                              value: 35,
                              title: '35%',
                              color: Colors.blue[400],
                              radius: 100,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            PieChartSectionData(
                              value: 28,
                              title: '28%',
                              color: Colors.green[400],
                              radius: 100,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            PieChartSectionData(
                              value: 22,
                              title: '22%',
                              color: Colors.orange[400],
                              radius: 100,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            PieChartSectionData(
                              value: 15,
                              title: '15%',
                              color: Colors.purple[400],
                              radius: 100,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Leyenda
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      children: [
                        _buildLegendItem('Carlos', Colors.blue[400]!),
                        _buildLegendItem('Juan', Colors.green[400]!),
                        _buildLegendItem('Pedro', Colors.orange[400]!),
                        _buildLegendItem('Luis', Colors.purple[400]!),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Tabla de rankings
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Barberos (por Ingresos)',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildRankingRow(1, 'Carlos López', '\$125,000', '⭐⭐⭐⭐⭐'),
                    _buildRankingRow(2, 'Juan García', '\$98,500', '⭐⭐⭐⭐'),
                    _buildRankingRow(3, 'Pedro Martínez', '\$87,300', '⭐⭐⭐⭐'),
                    _buildRankingRow(4, 'Luis Rodríguez', '\$72,200', '⭐⭐⭐'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Gráfica de Satisfacción
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calificación de Clientes',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 250,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceEvenly,
                          maxY: 100,
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (value) {
                              return FlLine(
                                color: Colors.grey[300],
                                strokeWidth: 1,
                              );
                            },
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                getTitlesWidget: (value, meta) {
                                  final ratings = ['5⭐', '4⭐', '3⭐', '2⭐', '1⭐'];
                                  int index = value.toInt();
                                  return Text(ratings[index < ratings.length ? index : 0]);
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  return Text('${value.toInt()}');
                                },
                              ),
                            ),
                          ),
                          barGroups: [
                            BarChartGroupData(
                              x: 0,
                              barRods: [
                                BarChartRodData(
                                  toY: 85,
                                  color: Colors.green[400],
                                  width: 25,
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 1,
                              barRods: [
                                BarChartRodData(
                                  toY: 12,
                                  color: Colors.yellow[400],
                                  width: 25,
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 2,
                              barRods: [
                                BarChartRodData(
                                  toY: 2,
                                  color: Colors.orange[400],
                                  width: 25,
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 3,
                              barRods: [
                                BarChartRodData(
                                  toY: 1,
                                  color: Colors.red[400],
                                  width: 25,
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 4,
                              barRods: [
                                BarChartRodData(
                                  toY: 0,
                                  color: Colors.red[600],
                                  width: 25,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required Color? bgColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: bgColor,
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 32),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildRankingRow(int position, String name, String income, String rating) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: position == 1
                  ? Colors.amber[300]
                  : position == 2
                      ? Colors.grey[400]
                      : Colors.orange[300],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                position.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  rating,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            income,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green[600],
            ),
          ),
        ],
      ),
    );
  }
}
