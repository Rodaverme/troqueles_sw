# Elite Barber Shop - Demo

Una aplicación Flutter moderna para gestión de peluquería con interfaz Fluent UI. Esta es una **demo funcional** que utiliza datos ficticios en memoria, sin dependencias de base de datos.

## Cambios Realizados

### Transformación de Negocio
✅ **De "Troqueles SW" a "Elite Barber Shop"**
- Renovado nombre y branding
- Adaptado para usar como demo de una peluquería
- Interfaz profesional y moderna

### Limpieza de Código Legacy
✅ **Eliminación de código de base de datos viejo**
- Comentados archivos viejos de Isar/SQLite que no se utilizan
- Removidos imports problemáticos de paquetes no existentes
- Limpiados archivos `.g.dart` generados por build_runner que causaban conflictos

### Corrección de Errores de Compilación
✅ **Corregidos errores de sintaxis y compilación**
- Reemplazados colores inválidos (`Colors.black08`, `Colors.black05`) con `Colors.black.withValues(alpha: ...)`
- Corregidos paréntesis faltantes en `loginScreen.dart`
- Actualizado nombre del paquete de `troqueles_sw` a `elite_barber_shop` en todos los imports

### Sistema de Providers de Demo
✅ **Creado sistema de stub providers**
- Archivo `stub_providers.dart` con providers que retornan datos ficticios
- Re-exportados desde archivos de provider para evitar quiebre de imports
- Permite que la UI funcione sin conexión a base de datos

### Depuración y Validación
✅ **Compilación exitosa**
- Build web funcional: `flutter build web`
- App ejecutándose: `flutter run -d chrome`
- Flutter analyze mostrando solo warnings menores (style, deprecations)

## Características Actuales

### Pantalla de Login
- Sistema de autenticación visual
- Datos de demoaceso automático
- Branding de Elite Barber Shop

### Dashboard Administrativo
- Resumen de estadísticas
- Tabla de citas pendientes
- Servicios disponibles (con datos ficticios)

### Interfaz Fluent UI
- Tema claro/oscuro/alto contraste
- Control de tamaño de fuente
- Navegación intuitiva

## Datos de Demo

La aplicación utiliza datos ficticios generados en memoria para demostrar el funcionamiento:
- **Clientes**: Datos de ejemplo
- **Citas**: Citas pendientes y completadas
- **Servicios**: Servicios de peluquería disponibles
- **Operarios**: Personal de la peluquería

**Nota**: Los datos se regeneran cada vez que se inicia la aplicación.

## Cómo Ejecutar

### Requerimientos
- Flutter SDK 3.5.3 o superior
- Chrome, Edge o navegador web compatible

### Compilación Web
```bash
flutter clean
flutter pub get
flutter build web
```

### Ejecución en Desarrollo
```bash
flutter run -d chrome
```

## Estructura del Proyecto

```
lib/
├── main.dart                 # Entrada de la aplicación
├── config/                   # Configuraciones
├── domain/                   # Lógica de negocio
│   ├── entities/            # Modelos de datos
│   └── ...                  # (archivos legacy comentados)
├── infrastructure/          # Implementaciones
│   └── ...                  # (datasources legacy comentados)
├── presentation/            # UI y Riverpod
│   ├── providers/           # Riverpod state management
│   ├── screens/             # Pantallas
│   └── widgets/             # Componentes reutilizables
└── utils/                   # Utilidades y helpers
```

## Providers Disponibles

Los siguientes providers de Riverpod están disponibles con datos ficticios:

```dart
- generalProvider          // Información general de estadísticas
- troquelProvider          // Lista de troqueles
- procesoProvider          // Procesos/proyectos
- operarioProvider         // Operarios/empleados
- materialProvider         // Materiales disponibles
- consumoProvider          // Consumo de materiales
- selectedProcesoProvider  // Proceso seleccionado
- selectedMaterialProvider // Material seleccionado
```

## Notas de Desarrollo

### Archivos Legacy Comentados
Los siguientes archivos fueron comentados porque dependen de la base de datos Isar/SQLite que se removió:
- `lib/domain/datasource/*.dart`
- `lib/domain/repositories/*.dart`
- `lib/infrastructure/datasource/*.dart`
- `lib/infrastructure/repositories/*.dart`
- `lib/infrastructure/migration/*.dart`
- Archivos `*.g.dart` generados

### Depuración
Si se necesita hacer debug, revisar `presentation/providers/stub_providers.dart` para modificar los datos de demostración.

## Próximos Pasos

Para pasar de demo a producción:
1. Implementar base de datos real (Firebase, PostgreSQL, etc.)
2. Crear providers reales basados en los stubs actuales
3. Implementar autenticación real
4. Conectar API backend
5. Agregar persistencia de datos

## Licencia

Demo privada - Elite Barber Shop v2.0

---

**¡La aplicación está lista para demostración!** ✨
