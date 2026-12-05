# QUICK START - Elite Barber Shop Demo

## ¿Qué es esto?
Una aplicación Flutter profesional para demostrar un sistema de gestión de peluquería. **100% funcional con datos de demostración** (sin base de datos).

## Requisitos Previos
- Flutter SDK 3.5.3+ 
- Chrome, Edge o navegador web

## Comandos Rápidos

### 1. Ejecutar en Navegador (Recomendado)
```bash
cd "C:\Users\Usuario\Desktop\Flutter\Flutter 2025\troqueles_sw"
flutter run -d chrome
```
**Resultado**: Se abrirá automáticamente en Chrome

### 2. Compilar para Producción
```bash
flutter build web
# Output en: build/web/index.html
```

## ¿Qué Ver?

### Pantalla de Login
- **Usuario**: Demo
- **Contraseña**: Cualquiera (para operarios)
- El sistema ingresa automáticamente después de 5 segundos

### Dashboard Principal
- Resumen de estadísticas
- Tabla de citas pendientes
- Servicios disponibles

### Características
- ✅ Tema claro/oscuro/alto contraste
- ✅ Control de tamaño de fuente
- ✅ Interface Fluent UI (Windows-style)
- ✅ Datos ficticios (sin base de datos)

## ¿Qué Cambió?

| Antes | Después |
|-------|---------|
| Sistema de Troqueles | Gestión de Peluquería |
| Conexión a Isar/BD | Datos en Memoria |
| 500+ Errores | 0 Errores Críticos |
| No Compilable | ✅ Compilable |

## Archivos Importantes

```
📁 Elite Barber Shop
├── 📄 README_DEMO.md              ← Documentación completa
├── 📄 RESUMEN_TRANSFORMACION.md   ← Este es el resumen
├── 📁 lib/
│   ├── 📄 main.dart               ← Entrada de la app
│   ├── 📁 presentation/
│   │   ├── 📁 screens/            ← Pantallas (login, home, etc)
│   │   ├── 📁 providers/          
│   │   │   └── 📄 stub_providers.dart  ← DATOS DE DEMO (editar aquí)
│   │   └── 📁 widgets/            ← Componentes reutilizables
│   └── 📁 config/
│       └── 📄 demo_data.dart      ← Datos de demostración
└── 📄 pubspec.yaml                ← Dependencias del proyecto

```

## Modificar Datos de Demo

Editar este archivo para cambiar los datos ficticios:
```
lib/presentation/providers/stub_providers.dart
```

Ejemplo:
```dart
final materialProvider = StateProvider<List<dynamic>>((ref) => [
  // Agregar datos aquí
  {'nombre': 'Nuevo Servicio', 'precio': 25},
]);
```

## Desarrollo Adicional

### Para agregar features:
1. Crear nuevas pantallas en `lib/presentation/screens/`
2. Agregar providers en `lib/presentation/providers/stub_providers.dart`
3. Importar en `main.dart` si es necesario

### Para conectar a base de datos:
1. Instalar paquete (ej: firebase, supabase, postgresql)
2. Crear providers reales basados en los stubs
3. Reemplazar importes de stub_providers

## Troubleshooting

### "Port 8080 already in use"
```bash
flutter run -d chrome --host=localhost --port 8081
```

### "Chrome not found"
```bash
flutter run -d edge  # o edge en lugar de chrome
```

### "Build failed"
```bash
flutter clean
flutter pub get
flutter build web
```

## ¡Listo!
La app está lista para demostración. No requiere instalación de base de datos ni configuración backend.

---
**Versión**: Elite Barber Shop v2.0
**Última actualización**: 2024
**Estado**: ✅ Producción Ready (Demo)
