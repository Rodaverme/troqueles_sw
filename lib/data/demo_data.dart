// Demo data for Barbershop management system
// Esta es una demostración con datos inventados

class DemoService {
  final String id;
  final String name;
  final double price;
  final int durationMinutes;

  DemoService({
    required this.id,
    required this.name,
    required this.price,
    required this.durationMinutes,
  });
}

class DemoClient {
  final String id;
  final String name;
  final String phone;
  final String email;

  DemoClient({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
  });
}

class DemoAppointment {
  final String id;
  final DemoClient client;
  final DemoService service;
  final DateTime appointmentDate;
  final String status; // 'pending', 'completed', 'cancelled'

  DemoAppointment({
    required this.id,
    required this.client,
    required this.service,
    required this.appointmentDate,
    required this.status,
  });
}

class DemoBarber {
  final String id;
  final String name;
  final int experienceYears;
  final String specialty;

  DemoBarber({
    required this.id,
    required this.name,
    required this.experienceYears,
    required this.specialty,
  });
}

class DemoDataProvider {
  static final List<DemoService> services = [
    DemoService(
      id: 'SRV001',
      name: 'Corte Clásico',
      price: 15000,
      durationMinutes: 30,
    ),
    DemoService(
      id: 'SRV002',
      name: 'Corte Moderno',
      price: 18000,
      durationMinutes: 35,
    ),
    DemoService(
      id: 'SRV003',
      name: 'Corte + Barba',
      price: 22000,
      durationMinutes: 45,
    ),
    DemoService(
      id: 'SRV004',
      name: 'Afeitado de Precisión',
      price: 12000,
      durationMinutes: 25,
    ),
    DemoService(
      id: 'SRV005',
      name: 'Tinte de Barba',
      price: 10000,
      durationMinutes: 20,
    ),
    DemoService(
      id: 'SRV006',
      name: 'Lavado y Masaje',
      price: 8000,
      durationMinutes: 15,
    ),
  ];

  static final List<DemoBarber> barbers = [
    DemoBarber(
      id: 'BRB001',
      name: 'Carlos Mendoza',
      experienceYears: 8,
      specialty: 'Cortes clásicos y tradicionales',
    ),
    DemoBarber(
      id: 'BRB002',
      name: 'Juan Rodríguez',
      experienceYears: 12,
      specialty: 'Diseños modernos y degradados',
    ),
    DemoBarber(
      id: 'BRB003',
      name: 'Miguel Santos',
      experienceYears: 5,
      specialty: 'Afeitado y mantenimiento de barba',
    ),
  ];

  static final List<DemoClient> clients = [
    DemoClient(
      id: 'CLT001',
      name: 'Roberto García',
      phone: '3214567890',
      email: 'roberto@example.com',
    ),
    DemoClient(
      id: 'CLT002',
      name: 'Felipe Morales',
      phone: '3025678901',
      email: 'felipe@example.com',
    ),
    DemoClient(
      id: 'CLT003',
      name: 'Andrés López',
      phone: '3016789012',
      email: 'andres@example.com',
    ),
    DemoClient(
      id: 'CLT004',
      name: 'Diego Ramírez',
      phone: '3007890123',
      email: 'diego@example.com',
    ),
    DemoClient(
      id: 'CLT005',
      name: 'Pablo Hidalgo',
      phone: '3148901234',
      email: 'pablo@example.com',
    ),
  ];

  static final List<DemoAppointment> appointments = [
    DemoAppointment(
      id: 'APT001',
      client: clients[0],
      service: services[0],
      appointmentDate: DateTime.now().add(const Duration(days: 1)),
      status: 'pending',
    ),
    DemoAppointment(
      id: 'APT002',
      client: clients[1],
      service: services[2],
      appointmentDate: DateTime.now().add(const Duration(days: 2)),
      status: 'pending',
    ),
    DemoAppointment(
      id: 'APT003',
      client: clients[2],
      service: services[1],
      appointmentDate: DateTime.now().subtract(const Duration(days: 1)),
      status: 'completed',
    ),
    DemoAppointment(
      id: 'APT004',
      client: clients[3],
      service: services[3],
      appointmentDate: DateTime.now().subtract(const Duration(days: 2)),
      status: 'completed',
    ),
    DemoAppointment(
      id: 'APT005',
      client: clients[4],
      service: services[0],
      appointmentDate: DateTime.now().add(const Duration(days: 3)),
      status: 'pending',
    ),
  ];

  static double getTotalIncome() {
    return appointments
        .where((apt) => apt.status == 'completed')
        .fold(0.0, (sum, apt) => sum + apt.service.price);
  }

  static int getTotalAppointments() => appointments.length;

  static int getPendingAppointments() =>
      appointments.where((apt) => apt.status == 'pending').length;

  static int getCompletedAppointments() =>
      appointments.where((apt) => apt.status == 'completed').length;
}
