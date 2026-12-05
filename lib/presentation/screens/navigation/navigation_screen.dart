import 'dart:io';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart';
import 'package:troqueles_sw/config/user_type.dart';
import 'package:troqueles_sw/presentation/screens/home_screen.dart';
import 'package:troqueles_sw/presentation/screens/accessibility/accessibility_screen.dart';
import 'package:go_router/go_router.dart';

class NavigationScreen extends StatefulWidget {
  static const name = 'Navegation_Screen';
  final UserType userType;

  const NavigationScreen({super.key, required this.userType});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return NavigationView(
      appBar: const NavigationAppBar(
        leading: Center(
          child: Text(
            '✂️',
            style: TextStyle(fontSize: 30),
          ),
        ),
        title: Center(
          child: Text(
            'Elite Barber Shop - Sistema de Gestión',
            style: TextStyle(fontSize: 28),
          ),
        ),
      ),
      pane: NavigationPane(
        size: NavigationPaneSize(openMaxWidth: size.width * 0.20),
        header: const Padding(
          padding: EdgeInsets.only(left: 20),
        ),
        items: [
          PaneItem(
            icon: const Icon(Icons.home),
            body: HomeScreen(userType: widget.userType),
            title: const Text('Inicio'),
          ),
          PaneItemHeader(header: const Text('Citas y Clientes')),
          PaneItem(
            icon: const Icon(Icons.calendar_month),
            body: const SizedBox.shrink(),
            title: const Text('Citas Programadas'),
          ),
          PaneItem(
            icon: const Icon(Icons.people),
            body: const SizedBox.shrink(),
            title: const Text('Clientes'),
          ),
          PaneItemHeader(header: const Text('Servicios y Barberos')),
          PaneItem(
            icon: const Icon(Icons.home_repair_service),
            body: const SizedBox.shrink(),
            title: const Text('Servicios'),
          ),
          PaneItem(
            enabled: widget.userType != UserType.operario,
            icon: const Icon(Icons.person),
            body: const SizedBox.shrink(),
            title: const Text('Barberos'),
          ),
          PaneItemHeader(header: const Text('Reportes y Análisis')),
          PaneItem(
            enabled: widget.userType != UserType.operario,
            icon: const Icon(Icons.bar_chart),
            body: const SizedBox.shrink(),
            title: const Text('Ingresos'),
          ),
          PaneItem(
            enabled: widget.userType != UserType.operario,
            icon: const Icon(Icons.assessment),
            body: const SizedBox.shrink(),
            title: const Text('Estadísticas'),
          ),
          PaneItem(
            enabled: widget.userType != UserType.operario,
            icon: const Icon(Icons.summarize),
            body: const SizedBox.shrink(),
            title: const Text('Resumen Diario'),
          ),
          PaneItemHeader(header: const Text('Configuración')),
          PaneItem(
            icon: const Icon(Icons.accessibility_new),
            body: const AccessibilityScreen(),
            title: const Text('Accesibilidad'),
          ),
          PaneItem(
            icon: const Icon(Icons.settings),
            body: const SizedBox.shrink(),
            title: const Text('Configuración'),
          ),
          PaneItem(
            icon: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            body: const Text(''),
            onTap: () {
              context.go('/');
            },
          ),
          PaneItem(
            icon: const Icon(Icons.exit_to_app,
                color: Color.fromRGBO(255, 0, 0, 1)),
            title: const Text('Salir'),
            body: const Text(''),
            onTap: () {
              exit(0);
            },
          ),
        ],
        selected: _currentIndex,
        displayMode: PaneDisplayMode.auto,
        onChanged: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
      ),
    );
  }
}
