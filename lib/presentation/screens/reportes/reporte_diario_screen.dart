import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReporteDiarioScreen extends StatefulWidget {
  const ReporteDiarioScreen({super.key});

  @override
  State<ReporteDiarioScreen> createState() => _ReporteDiarioScreenState();
}

class _ReporteDiarioScreenState extends State<ReporteDiarioScreen> {
  late DateTime fechaSeleccionada;

  @override
  void initState() {
    super.initState();
    fechaSeleccionada = DateTime.now();
  }

  List<Map<String, dynamic>> _obtenerTrabajosDelDia() {
    return [
      {
        'barbero': 'Carlos López',
        'hora': '09:00 AM',
        'cliente': 'Juan Pérez',
        'servicio': 'Corte Clásico',
        'duracion': '30 min',
        'ingreso': 25000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Juan García',
        'hora': '09:30 AM',
        'cliente': 'Pedro García',
        'servicio': 'Corte Moderno',
        'duracion': '35 min',
        'ingreso': 30000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Carlos López',
        'hora': '10:00 AM',
        'cliente': 'Luis Martínez',
        'servicio': 'Afeitado Premium',
        'duracion': '25 min',
        'ingreso': 20000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Pedro Martínez',
        'hora': '10:30 AM',
        'cliente': 'Roberto López',
        'servicio': 'Corte Clásico',
        'duracion': '30 min',
        'ingreso': 25000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Juan García',
        'hora': '11:15 AM',
        'cliente': 'Miguel Rodríguez',
        'servicio': 'Corte Moderno + Barba',
        'duracion': '45 min',
        'ingreso': 35000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Luis Rodríguez',
        'hora': '12:00 PM',
        'cliente': 'Francisco Torres',
        'servicio': 'Corte Clásico',
        'duracion': '30 min',
        'ingreso': 25000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Carlos López',
        'hora': '02:00 PM',
        'cliente': 'Andrés González',
        'servicio': 'Corte Moderno',
        'duracion': '35 min',
        'ingreso': 30000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Pedro Martínez',
        'hora': '02:45 PM',
        'cliente': 'Raúl Hernández',
        'servicio': 'Afeitado Premium',
        'duracion': '25 min',
        'ingreso': 20000,
        'estado': 'Completado',
      },
      {
        'barbero': 'Juan García',
        'hora': '03:30 PM',
        'cliente': 'Diego Sánchez',
        'servicio': 'Corte Moderno',
        'duracion': '35 min',
        'ingreso': 30000,
        'estado': 'En Proceso',
      },
      {
        'barbero': 'Luis Rodríguez',
        'hora': '04:15 PM',
        'cliente': 'Carlos Ruiz',
        'servicio': 'Corte Clásico',
        'duracion': '30 min',
        'ingreso': 25000,
        'estado': 'Programado',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final trabajosDelDia = _obtenerTrabajosDelDia();
    final completados = trabajosDelDia.where((t) => t['estado'] == 'Completado').length;
    final enProceso = trabajosDelDia.where((t) => t['estado'] == 'En Proceso').length;
    final programados = trabajosDelDia.where((t) => t['estado'] == 'Programado').length;
    final ingresoTotal = trabajosDelDia
        .where((t) => t['estado'] == 'Completado')
        .fold<double>(0, (sum, t) => sum + (t['ingreso'] as int).toDouble());
    final promedioPorCita = completados > 0 ? ingresoTotal / completados : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('📅 Reporte Diario'),
        centerTitle: true,
        backgroundColor: Colors.amber[700],
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.grey[100]!, Colors.amber[50]!],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selector de fecha
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, color: Colors.amber[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        DateFormat('EEEE, d MMMM yyyy', 'es_ES')
                            .format(fechaSeleccionada),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: fechaSeleccionada,
                          firstDate: DateTime(2024),
                          lastDate: DateTime(2025),
                        );
                        if (picked != null) {
                          setState(() {
                            fechaSeleccionada = picked;
                          });
                        }
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Cambiar'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Cards de resumen
              Row(
                children: [
                  Expanded(
                    child: _buildResumenCard(
                      title: 'Completados',
                      value: completados.toString(),
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildResumenCard(
                      title: 'En Proceso',
                      value: enProceso.toString(),
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildResumenCard(
                      title: 'Programados',
                      value: programados.toString(),
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Cards de ingresos
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ingreso del Día',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$${ingresoTotal.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Promedio por Cita',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$${promedioPorCita.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Tabla de trabajos
              Text(
                'Trabajos Realizados',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: trabajosDelDia.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: Colors.grey[200],
                  ),
                  itemBuilder: (context, index) {
                    final trabajo = trabajosDelDia[index];
                    return _buildTrabajoBarra(
                      hora: trabajo['hora'],
                      barbero: trabajo['barbero'],
                      cliente: trabajo['cliente'],
                      servicio: trabajo['servicio'],
                      duracion: trabajo['duracion'],
                      ingreso: trabajo['ingreso'],
                      estado: trabajo['estado'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResumenCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrabajoBarra({
    required String hora,
    required String barbero,
    required String cliente,
    required String servicio,
    required String duracion,
    required int ingreso,
    required String estado,
  }) {
    Color estadoColor;
    IconData estadoIcon;

    switch (estado) {
      case 'Completado':
        estadoColor = Colors.green;
        estadoIcon = Icons.check_circle;
        break;
      case 'En Proceso':
        estadoColor = Colors.orange;
        estadoIcon = Icons.access_time;
        break;
      case 'Programado':
        estadoColor = Colors.blue;
        estadoIcon = Icons.schedule;
        break;
      default:
        estadoColor = Colors.grey;
        estadoIcon = Icons.info;
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Hora
          SizedBox(
            width: 60,
            child: Text(
              hora,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Detalles
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  barbero,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$cliente • $servicio',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  duracion,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),

          // Ingreso
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '\$${ingreso ~/ 1000}K',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.green[700],
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Estado
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: estadoColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(estadoIcon, size: 12, color: estadoColor),
                const SizedBox(width: 4),
                Text(
                  estado,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: estadoColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
