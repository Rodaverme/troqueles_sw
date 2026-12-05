import 'package:flutter/material.dart';
import 'package:elite_barber_shop/data/demo_data.dart';

class BarberosScreen extends StatefulWidget {
  const BarberosScreen({super.key});

  @override
  State<BarberosScreen> createState() => _BarberosScreenState();
}

class _BarberosScreenState extends State<BarberosScreen> {
  @override
  Widget build(BuildContext context) {
    final barbers = DemoDataProvider.barbers;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('💇 Equipo de Barberos'),
        centerTitle: true,
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () => _showCrearBarberoDialog(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nuevo Barbero'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.grey[100]!, Colors.blue[50]!],
          ),
        ),
        child: barbers.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.people,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No hay barberos disponibles',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: size.width > 1200 ? 3 : (size.width > 800 ? 2 : 1),
                  childAspectRatio: 1.0,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemCount: barbers.length,
                itemBuilder: (context, index) {
                  final barber = barbers[index];
                  return _buildBarberCard(barber);
                },
              ),
      ),
    );
  }

  Widget _buildBarberCard(DemoBarber barber) {
    return Container(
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.blue[300]!, Colors.blue[600]!],
                  ),
                ),
                child: Center(
                  child: Text(
                    barber.name[0],
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                barber.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                barber.specialty,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          Column(
            children: [
              const SizedBox(height: 12),
              Divider(color: Colors.grey[300]),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.star, size: 20, color: Colors.amber[600]),
                      const SizedBox(height: 4),
                      Text(
                        barber.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.work_history, size: 20, color: Colors.blue[600]),
                      const SizedBox(height: 4),
                      Text(
                        '${barber.yearsExperience}a',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _mostrarFormularioAgendar(barber),
                  icon: const Icon(Icons.calendar_today, size: 16),
                  label: const Text('Agendar Cita'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _mostrarFormularioAgendar(DemoBarber barber) {
    showDialog(
      context: context,
      builder: (context) => FormularioAgendarCita(barber: barber),
    );
  }

  void _showCrearBarberoDialog() {
    showDialog(
      context: context,
      builder: (context) => FormularioCrearBarbero(onCrear: () {
        Navigator.pop(context);
        setState(() {});
      }),
    );
  }
}

class FormularioAgendarCita extends StatefulWidget {
  final DemoBarber barber;
  const FormularioAgendarCita({super.key, required this.barber});

  @override
  State<FormularioAgendarCita> createState() => _FormularioAgendarCitaState();
}

class _FormularioAgendarCitaState extends State<FormularioAgendarCita> {
  late TextEditingController clienteController;
  late TextEditingController telefonoController;
  String? servicioSeleccionado;
  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;

  @override
  void initState() {
    super.initState();
    clienteController = TextEditingController();
    telefonoController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Agendar Cita con ${widget.barber.name}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: clienteController,
                decoration: InputDecoration(
                  labelText: 'Nombre del Cliente',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: telefonoController,
                decoration: InputDecoration(
                  labelText: 'Teléfono',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: servicioSeleccionado,
                items: DemoDataProvider.services
                    .map((service) => DropdownMenuItem(
                          value: service.name,
                          child: Text(service.name),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => servicioSeleccionado = value),
                decoration: InputDecoration(
                  labelText: 'Seleccionar Servicio',
                  prefixIcon: const Icon(Icons.cut),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 90)),
                        );
                        if (date != null) {
                          setState(() => fechaSeleccionada = date);
                        }
                      },
                      icon: const Icon(Icons.calendar_today),
                      label: Text(
                        fechaSeleccionada != null
                            ? '${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}'
                            : 'Fecha',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (time != null) {
                          setState(() => horaSeleccionada = time);
                        }
                      },
                      icon: const Icon(Icons.access_time),
                      label: Text(
                        horaSeleccionada != null
                            ? '${horaSeleccionada!.hour}:${horaSeleccionada!.minute.toString().padLeft(2, '0')}'
                            : 'Hora',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (clienteController.text.isNotEmpty &&
                          servicioSeleccionado != null &&
                          fechaSeleccionada != null &&
                          horaSeleccionada != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Cita agendada para ${clienteController.text} con ${widget.barber.name}',
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Por favor completa todos los campos'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600],
                    ),
                    child: const Text('Agendar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    clienteController.dispose();
    telefonoController.dispose();
    super.dispose();
  }
}

class FormularioCrearBarbero extends StatefulWidget {
  final VoidCallback onCrear;
  const FormularioCrearBarbero({super.key, required this.onCrear});

  @override
  State<FormularioCrearBarbero> createState() => _FormularioCrearBarberoState();
}

class _FormularioCrearBarberoState extends State<FormularioCrearBarbero> {
  late TextEditingController nombreController;
  late TextEditingController especialidadController;
  late TextEditingController experienciaController;
  double ratingInicial = 4.5;

  @override
  void initState() {
    super.initState();
    nombreController = TextEditingController();
    especialidadController = TextEditingController();
    experienciaController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Crear Nuevo Barbero',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre Completo',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: especialidadController,
                decoration: InputDecoration(
                  labelText: 'Especialidad',
                  prefixIcon: const Icon(Icons.cut),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: experienciaController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Años de Experiencia',
                  prefixIcon: const Icon(Icons.work_history),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Rating Inicial: ${ratingInicial.toStringAsFixed(1)} / 5.0',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Slider(
                value: ratingInicial,
                min: 1,
                max: 5,
                divisions: 8,
                label: ratingInicial.toStringAsFixed(1),
                onChanged: (value) => setState(() => ratingInicial = value),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (nombreController.text.isNotEmpty &&
                          especialidadController.text.isNotEmpty &&
                          experienciaController.text.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text('Barbero ${nombreController.text} creado exitosamente'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        widget.onCrear();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Por favor completa todos los campos'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600],
                    ),
                    child: const Text('Crear Barbero'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nombreController.dispose();
    especialidadController.dispose();
    experienciaController.dispose();
    super.dispose();
  }
}
