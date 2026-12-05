# 🏗️ Estructura de la Aplicación - Elite Barber Shop

## Arquitectura de la Aplicación

```
elite_barber_shop/
│
├── 📱 lib/
│   ├── 🎨 presentation/           # Interfaz de usuario
│   │   ├── screens/
│   │   │   ├── home_screen.dart                    # ✨ Dashboard con KPIs
│   │   │   ├── login/
│   │   │   │   └── loginScreen.dart               # 🔐 Login con acceso automático
│   │   │   ├── navigation/
│   │   │   │   └── navigation_screen.dart         # 📍 Menú principal
│   │   │   ├── accessibility/
│   │   │   │   └── accessibility_screen.dart      # ♿ Temas y accesibilidad
│   │   │   └── [otras pantallas...]              # Futuras funcionalidades
│   │   │
│   │   ├── providers/
│   │   │   └── theme_provider.dart                # 🎨 Gestión de temas
│   │   │
│   │   ├── widgets/                               # Componentes reutilizables
│   │   └── [otros...]
│   │
│   ├── 💾 data/
│   │   └── demo_data.dart                         # 📊 Datos de demostración
│   │       ├── DemoService (Servicios)
│   │       ├── DemoClient (Clientes)
│   │       ├── DemoAppointment (Citas)
│   │       ├── DemoBarber (Barberos)
│   │       └── DemoDataProvider (Proveedor de datos)
│   │
│   ├── ⚙️ config/
│   │   ├── user_type.dart                         # Roles de usuario
│   │   ├── router/
│   │   │   └── app_router.dart                    # Router (alternativo)
│   │   └── theme/                                 # Configuración de temas
│   │
│   ├── 📋 domain/                                  # Lógica de negocio
│   │   ├── datasource/
│   │   ├── entities/
│   │   └── repositories/
│   │
│   ├── 🏗️ infrastructure/                         # Implementación
│   │   ├── datasource/
│   │   ├── migration/
│   │   └── repositories/
│   │
│   ├── 🛠️ utils/                                  # Utilidades
│   │   ├── input_decorations.dart
│   │   ├── validators.dart
│   │   └── mapeos.dart
│   │
│   └── 🚀 main.dart                               # Punto de entrada
│       ├── Configuración de temas
│       ├── Setup de Riverpod
│       └── Router principal (GoRouter)
│
├── 📱 android/                                    # Android platform
├── 🍎 ios/                                        # iOS platform  
├── 🐧 linux/                                      # Linux platform
├── 🪟 windows/                                    # Windows platform
├── 🌐 web/                                        # Web platform
├── 🧪 test/                                       # Tests
│
├── 📄 pubspec.yaml                                # Dependencias
├── 📖 README.md                                   # Documentación principal
├── 📝 CAMBIOS_REALIZADOS.md                       # Detalles de cambios
└── 📋 INSTRUCCIONES_FINALES.txt                   # Esta guía


## Flujo de Datos

```
┌─────────────────────────────────────────────────────────────┐
│                     DATOS DE DEMOSTRACIÓN                   │
│                    (lib/data/demo_data.dart)                │
│  ┌──────────────┬──────────────┬────────────┬────────────┐  │
│  │  Servicios   │   Clientes   │  Barberos  │   Citas    │  │
│  │  (6 items)   │  (5 items)   │ (3 items)  │ (5 items)  │  │
│  └──────────────┴──────────────┴────────────┴────────────┘  │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       ▼
        ┌──────────────────────────────────┐
        │   PROVIDERS (Riverpod/Provider)   │
        │   - Theme Provider                │
        │   - State Management              │
        └──────────────────────────────────┘
                       │
                       ▼
        ┌──────────────────────────────────┐
        │      PRESENTATION SCREENS        │
        │   - LoginScreen                   │
        │   - HomeScreen (Dashboard)        │
        │   - NavigationScreen              │
        │   - AccessibilityScreen           │
        └──────────────────────────────────┘
                       │
                       ▼
        ┌──────────────────────────────────┐
        │      UI COMPONENTS               │
        │   - KPI Cards                     │
        │   - Appointment Tables            │
        │   - Service Grid                  │
        │   - Navigation Menu               │
        └──────────────────────────────────┘
```


## Flujo de Navegación

```
                    ┌─────────────┐
                    │   START     │
                    └──────┬──────┘
                           │
                           ▼
                  ┌──────────────────┐
                  │  LoginScreen     │
                  │  ✂️ Elite Barber  │
                  └────┬────────┬────┘
                       │        │
            ┌──────────┘        └──────────┐
            │                              │
            ▼                              ▼
   ┌─────────────────┐          ┌────────────────────┐
   │ Barbero Access  │          │ Admin Access       │
   │ (Automático 5s) │          │ (Contraseña)       │
   └────────┬────────┘          └────────┬───────────┘
            │                            │
            └────────────┬───────────────┘
                         │
                         ▼
           ┌──────────────────────────┐
           │  NavigationScreen        │
           │  - Menu Lateral          │
           │  - Selected Screen       │
           └──────────────────────────┘
                         │
        ┌────────────────┼────────────────┐
        │                │                │
        ▼                ▼                ▼
   ┌─────────┐    ┌────────────┐    ┌──────────┐
   │  Inicio │    │   Citas    │    │ Reportes │
   │  (Home) │    │  y Clientes│    │   y más  │
   │         │    │            │    │          │
   │ - KPIs  │    │ - Citas    │    │ - Income │
   │ - Citas │    │ - Clientes │    │ - Stats  │
   │ - Svcs  │    │            │    │          │
   └─────────┘    └────────────┘    └──────────┘
```


## Estado de la Aplicación

```
┌──────────────────────────────────────────┐
│          APPLICATION STATE               │
├──────────────────────────────────────────┤
│                                          │
│  Theme Mode:                             │
│  ├─ Light                                │
│  ├─ Dark                                 │
│  └─ HighContrast                         │
│                                          │
│  User Type:                              │
│  ├─ Jefe (Administrador)                 │
│  └─ Operario (Barbero)                   │
│                                          │
│  Font Size:                              │
│  └─ Escalable para accesibilidad         │
│                                          │
│  Demo Data:                              │
│  ├─ 6 Servicios                          │
│  ├─ 3 Barberos                           │
│  ├─ 5 Clientes                           │
│  └─ 5 Citas                              │
│                                          │
└──────────────────────────────────────────┘
```


## Componentes Principales

### 🔐 LoginScreen
- Pantalla de bienvenida profesional
- Logo emoji ✂️
- Acceso automático en 5 segundos
- Dos roles: Barbero y Administrador
- Animaciones suaves

### 📊 HomeScreen
- Dashboard con KPIs visuales
- Tabla de próximas citas
- Grid de servicios disponibles
- Datos actualizados en tiempo real
- Responsive design

### 📍 NavigationScreen
- Menú lateral tipo Fluent UI
- Navegación basada en roles
- Fácil acceso a todas las funciones
- Acceso a accesibilidad
- Logout y exit

### ♿ AccessibilityScreen
- Selector de tema (Light/Dark/HighContrast)
- Control de tamaño de fuente
- Mejora de accesibilidad


## Dependencias Principales

```dart
// UI & Design
fluent_ui: ^4.9.2          // Windows Design System
flutter: sdk

// Enrutamiento
go_router: ^14.3.0         // Navegación moderna

// Gestión de Estado
flutter_riverpod: ^2.6.1   // State management
provider: ^6.1.4           // Alternativo

// Visualización
fl_chart: ^0.66.2          // Gráficos y charts

// Otros
intl: ^0.20.2              // Internacionalización
animate_do: ^3.3.4         // Animaciones
shared_preferences: ^2.2.2 // Almacenamiento local
```


## Convenciones de Código

### Nombramiento
- Files: snake_case (home_screen.dart)
- Classes: PascalCase (HomeScreen)
- Variables: camelCase (userName)
- Constants: SCREAMING_SNAKE_CASE (MAX_ATTEMPTS)

### Estructura
- Una clase por archivo
- Imports organizados (dart → flutter → packages)
- Métodos privados con _ prefijo
- Comentarios solo cuando sea necesario

### Widgets
- StatelessWidget para UI estática
- StatefulWidget para estado local
- ConsumerWidget para Riverpod

### Formato
- Líneas máximo 80-100 caracteres
- Indentación: 2 espacios
- Trailing commas en collections


## Punto de Entrada

```dart
// lib/main.dart

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // BD deshabilitada para modo demo
  
  runApp(const ProviderScope(child: MyApp()));
}

// MyApp = ConsumerWidget
//   - Configura temas
//   - Configura rutas (GoRouter)
//   - Aplica tema basado en preferencias
```


## Rutas de la Aplicación

```dart
GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: LoginScreen),
    GoRoute(
      path: '/navigation/:userType',
      builder: NavigationScreen(userType),
    ),
    GoRoute(path: '/accessibility', builder: AccessibilityScreen),
  ],
)
```


## Extensiones Futuras

Fácil de agregar:
1. ✅ Crear nuevo archivo en `lib/presentation/screens/`
2. ✅ Agregar ruta en GoRouter (main.dart)
3. ✅ Crear opción en menú (navigation_screen.dart)
4. ✅ Integrar datos desde demo_data.dart

Ejemplo:
```dart
// Nueva pantalla: appointments_screen.dart
class AppointmentsScreen extends StatelessWidget { ... }

// Agregar a navigation_screen.dart menú
PaneItem(
  icon: Icons.calendar,
  body: AppointmentsScreen(),
  title: Text('Citas'),
)
```
