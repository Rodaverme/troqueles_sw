// Demo data for Barbershop management system
// Esta es una demostración con datos inventados

class DemoService {
  final String id;
  final String name;
  final String description;
  final double price;
  final int duration; // en minutos

  DemoService({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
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
  final String clientName;
  final String serviceName;
  final double servicePrice;
  final String barberName;
  final DateTime date;
  final String status; // 'Pendiente', 'Completada'

  DemoAppointment({
    required this.id,
    required this.clientName,
    required this.serviceName,
    required this.servicePrice,
    required this.barberName,
    required this.date,
    required this.status,
  });
}

class DemoBarber {
  final String id;
  final String name;
  final int yearsExperience;
  final String specialty;
  final double rating; // 1-5

  DemoBarber({
    required this.id,
    required this.name,
    required this.yearsExperience,
    required this.specialty,
    required this.rating,
  });
}

class DemoDataProvider {
  static final List<DemoService> services = [
    DemoService(
      id: 'SRV001',
      name: 'Corte Clásico',
      description: 'Corte tradicional con navaja y tijeras profesionales',
      price: 25000,
      duration: 30,
    ),
    DemoService(
      id: 'SRV002',
      name: 'Corte Moderno',
      description: 'Corte con degradado y líneas modernas',
      price: 30000,
      duration: 35,
    ),
    DemoService(
      id: 'SRV003',
      name: 'Corte + Barba',
      description: 'Corte completo más arreglo y tinte de barba',
      price: 45000,
      duration: 50,
    ),
    DemoService(
      id: 'SRV004',
      name: 'Afeitado de Precisión',
      description: 'Afeitado con navaja y acabado perfecto',
      price: 20000,
      duration: 25,
    ),
    DemoService(
      id: 'SRV005',
      name: 'Tinte de Barba',
      description: 'Coloración profesional de barba',
      price: 15000,
      duration: 20,
    ),
    DemoService(
      id: 'SRV006',
      name: 'Lavado y Masaje',
      description: 'Lavado relajante con masaje capilar',
      price: 12000,
      duration: 15,
    ),
  ];

  static final List<DemoBarber> barbers = [
    DemoBarber(
      id: 'BRB001',
      name: 'Carlos Mendoza',
      yearsExperience: 8,
      specialty: 'Cortes clásicos y tradicionales',
      rating: 4.8,
    ),
    DemoBarber(
      id: 'BRB002',
      name: 'Juan Rodríguez',
      yearsExperience: 12,
      specialty: 'Diseños modernos y degradados',
      rating: 4.9,
    ),
    DemoBarber(
      id: 'BRB003',
      name: 'Miguel Santos',
      yearsExperience: 5,
      specialty: 'Afeitado y mantenimiento de barba',
      rating: 4.7,
    ),
  ];

  static final List<DemoClient> clients = [
    DemoClient(
      id: 'CLT001',
      name: 'Roberto García',
      phone: '321-456-7890',
      email: 'roberto@example.com',
    ),
    DemoClient(
      id: 'CLT002',
      name: 'Felipe Morales',
      phone: '302-567-8901',
      email: 'felipe@example.com',
    ),
    DemoClient(
      id: 'CLT003',
      name: 'Andrés López',
      phone: '301-678-9012',
      email: 'andres@example.com',
    ),
    DemoClient(
      id: 'CLT004',
      name: 'Diego Ramírez',
      phone: '300-789-0123',
      email: 'diego@example.com',
    ),
    DemoClient(
      id: 'CLT005',
      name: 'Pablo Hidalgo',
      phone: '314-890-1234',
      email: 'pablo@example.com',
    ),
  ];

  static final List<DemoAppointment> appointments = [
    DemoAppointment(
      id: 'APT001',
      clientName: 'Roberto García',
      serviceName: 'Corte Clásico',
      servicePrice: 25000,
      barberName: 'Carlos Mendoza',
      date: DateTime.now().add(const Duration(days: 1, hours: 10)),
      status: 'Pendiente',
    ),
    DemoAppointment(
      id: 'APT002',
      clientName: 'Felipe Morales',
      serviceName: 'Corte + Barba',
      servicePrice: 45000,
      barberName: 'Juan Rodríguez',
      date: DateTime.now().add(const Duration(days: 2, hours: 14)),
      status: 'Pendiente',
    ),
    DemoAppointment(
      id: 'APT003',
      clientName: 'Andrés López',
      serviceName: 'Corte Moderno',
      servicePrice: 30000,
      barberName: 'Juan Rodríguez',
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: 'Completada',
    ),
    DemoAppointment(
      id: 'APT004',
      clientName: 'Diego Ramírez',
      serviceName: 'Afeitado de Precisión',
      servicePrice: 20000,
      barberName: 'Miguel Santos',
      date: DateTime.now().subtract(const Duration(days: 2)),
      status: 'Completada',
    ),
    DemoAppointment(
      id: 'APT005',
      clientName: 'Pablo Hidalgo',
      serviceName: 'Corte Clásico',
      servicePrice: 25000,
      barberName: 'Carlos Mendoza',
      date: DateTime.now().add(const Duration(days: 3, hours: 16)),
      status: 'Pendiente',
    ),
  ];

  static double getTotalIncome() {
    return appointments
        .where((apt) => apt.status == 'Completada')
        .fold(0.0, (sum, apt) => sum + apt.servicePrice);
  }

  static int getTotalAppointments() => appointments.length;

  static int getPendingAppointments() =>
      appointments.where((apt) => apt.status == 'Pendiente').length;

  static int getCompletedAppointments() =>
      appointments.where((apt) => apt.status == 'Completada').length;
}
