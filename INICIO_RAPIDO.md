# 🚀 INICIO RÁPIDO - Elite Barber Shop

## ¿Qué es esto?

Una **demostración profesional** de una aplicación Flutter de gestión de peluquería.
Transformada de un sistema industrial de troqueles a una solución de negocio real.

---

## ⚡ 3 Pasos para Empezar

### 1️⃣ Abre PowerShell o CMD

### 2️⃣ Ve a la carpeta del proyecto
```bash
cd "C:\Users\Usuario\Desktop\Flutter\Flutter 2025\troqueles_sw"
```

### 3️⃣ Ejecuta la app
```bash
flutter run -d windows
```

**¡Eso es todo!** La app se abrirá automáticamente. 🎉

---

## 📺 Lo que Verás

### Paso 1: Pantalla de Login (5 segundos)
- Aparece el logo de **Elite Barber Shop** ✂️
- Verás dos botones: "Barbero" y "Administrador"
- **En 5 segundos**: Se abre automáticamente como Barbero

### Paso 2: Dashboard
- **Resumen del día** con 3 números principales
- **Tabla de próximas citas** con clientes
- **Grid de servicios** disponibles

### Paso 3: Menú Lateral
- Puedes explorar diferentes secciones
- Ver citas, clientes, servicios
- Acceder a reportes y configuración

---

## 🎨 Características Que Verás

### Dashboard (Inicio)
- 📊 KPI #1: Citas Pendientes (3)
- 📊 KPI #2: Citas Completadas (2)
- 📊 KPI #3: Ingresos ($110,000)
- 📋 Tabla con próximas citas
- 💇 Grid con 6 servicios diferentes

### Menú (Izquierda)
- 🏠 Inicio
- 👥 Citas y Clientes
- 💇 Servicios y Barberos
- 📊 Reportes y Análisis
- ⚙️ Configuración
- 🌙 Accesibilidad (temas)
- 🚪 Logout
- ❌ Salir

---

## 🎨 Prueba los Temas

En el menú → **Accesibilidad** → Puedes cambiar:
- 🌞 **Light Theme** (claro)
- 🌙 **Dark Theme** (oscuro)
- ⭕ **High Contrast** (amarillo/negro)

---

## 📊 Datos Que Cargan Automáticamente

### Servicios (6 tipos)
- Corte Clásico: $15,000
- Corte Moderno: $18,000
- Corte + Barba: $22,000
- Afeitado: $12,000
- Tinte: $10,000
- Lavado y Masaje: $8,000

### Citas (5 programadas)
- 3 pendientes (próximas)
- 2 completadas (pasadas)

### Clientes (5 registrados)
- Roberto García
- Felipe Morales
- Andrés López
- Diego Ramírez
- Pablo Hidalgo

---

## 🛠️ Herramientas Necesarias

Estas ya deberías tenerlas:
- ✅ Flutter 3.5.3
- ✅ Dart 3.1.0+
- ✅ Windows/macOS/Linux

**Si no tienes Flutter:**
```bash
# Descargar desde
https://flutter.dev/docs/get-started/install
```

---

## 📁 Dónde Están los Archivos Importantes

```
📂 Carpeta del Proyecto
├─ 📄 lib/data/demo_data.dart
│  └─ Aquí están los datos (servicios, clientes, citas)
│
├─ 📄 lib/presentation/screens/home_screen.dart
│  └─ La pantalla del dashboard
│
├─ 📄 lib/presentation/screens/login/loginScreen.dart
│  └─ La pantalla de login
│
└─ 📄 lib/main.dart
   └─ Punto de entrada de la aplicación
```

---

## 🔧 Si Tienes Problemas

### "Flutter no se encuentra"
```bash
# Verifica que Flutter esté instalado
flutter --version

# O reinstálalo desde https://flutter.dev
```

### "Error de dependencias"
```bash
# Actualiza las dependencias
flutter pub get

# O limpia y reinstala
flutter clean
flutter pub get
```

### "Puerto en uso"
```bash
# Usa otro puerto
flutter run -d windows --debug-port 12345
```

### "Problemas con Windows"
```bash
# Verifica Visual Studio
flutter doctor

# Si falta, sigue las recomendaciones
```

---

## 💡 Qué Puedes Hacer

✅ Ver el dashboard con datos reales  
✅ Explorar el menú de navegación  
✅ Cambiar entre temas (light/dark)  
✅ Escalar el tamaño de las fuentes  
✅ Revisar el código fuente  
✅ Adaptar los datos para tu propio proyecto  

---

## 📚 Aprende Más

Lee estos archivos para entender más:
- **README.md** → Descripción completa del proyecto
- **CAMBIOS_REALIZADOS.md** → Qué cambió
- **ARQUITECTURA.md** → Cómo funciona internamente
- **RESUMEN_FINAL.txt** → Resumen visual

---

## 🎓 ¿Qué Demuestra?

Esta app muestra que puedes:
- ✅ Transformar proyectos complejos
- ✅ Crear interfaces modernas
- ✅ Gestionar datos sin base de datos
- ✅ Implementar accesibilidad
- ✅ Escribir código limpio
- ✅ Documentar profesionalmente
- ✅ Usar tecnologías modernas (Flutter, Riverpod, GoRouter)

---

## 🚀 Próximos Pasos

Si quieres expandir la demo:

### Agregar más citas
Edita `lib/data/demo_data.dart`:
```dart
static final List<DemoAppointment> appointments = [
  // Agregar más aquí
];
```

### Cambiar precios
En el mismo archivo, edita la lista de servicios:
```dart
DemoService(
  id: 'SRV001',
  name: 'Mi Servicio',
  price: 20000,  // Nuevo precio
  durationMinutes: 45,
),
```

### Agregar nueva pantalla
1. Crea `lib/presentation/screens/mi_pantalla.dart`
2. Agrégalo al menú en `navigation_screen.dart`
3. Personaliza como desees

---

## 📞 Resumen Rápido

| Elemento | Valor |
|----------|-------|
| Nombre | Elite Barber Shop |
| Tipo | Demo profesional |
| Plataforma | Windows, macOS, Linux |
| Acceso | Automático (5 segundos) |
| Datos | Ficticios (en memoria) |
| Temas | Light, Dark, HighContrast |
| Tiempo Setup | < 2 minutos |
| Dependencias | 0 (todo incluido) |

---

## ✨ ¡Que Disfrutes!

Ejecuta esto ahora:
```bash
cd "C:\Users\Usuario\Desktop\Flutter\Flutter 2025\troqueles_sw"
flutter run -d windows
```

¡Tu app de demostración está lista! 🎉
