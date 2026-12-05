# 🚀 Elite Barber Shop - Cómo Ejecutar

## Descripción
Esta es una **demostración de un sistema de gestión para una peluquería** llamada **Elite Barber Shop**. 
La aplicación fue transformada desde un sistema de troqueles (Smurfut Westrock) a una demo funcional con datos ficticios.

> ⚠️ **NOTA IMPORTANTE**: Esta es una **DEMOSTRACIÓN SIN BASE DE DATOS**. 
> Todos los datos son ficticios y no se persisten en ningún almacenamiento.

---

## ✅ Requisitos Previos

- **Flutter** SDK instalado (versión 3.13 o superior)
- **Chrome** navegador (para ejecutar la versión web)
- **Git** (opcional)

---

## 🎯 Cómo Ejecutar

### Opción 1: Ejecutar en Chrome (RECOMENDADO)

```bash
cd "C:\Users\Usuario\Desktop\Flutter\Flutter 2025\troqueles_sw"
flutter run -d chrome
```

**Tiempo estimado**: 2-3 minutos en la primera ejecución

### Opción 2: Usar la versión compilada

```bash
cd "C:\Users\Usuario\Desktop\Flutter\Flutter 2025\troqueles_sw"
flutter build web
# La app compilada estará en: build/web/
```

Luego abre `build/web/index.html` en tu navegador.

---

## 🔐 Credenciales de Login

### Como Operario:
- Presiona "Entrar como Operario"
- O espera 5 segundos para acceso automático

### Como Jefe:
- Presiona "Entrar como Jefe"
- Contraseña: `Abundancia2025*`
- O espera 5 segundos para acceso automático como operario

---

## 📱 Funcionalidades Implementadas

### ✅ Pantallas Funcionales:
- **Login Screen**: Pantalla de bienvenida con acceso automático en 5 segundos
- **Home Screen**: Dashboard con estadísticas ficticias
  - Resumen de servicios disponibles
  - Información de barberos
  - Clientes atendidos (datos demo)
  - Ingresos del día (datos ficticios)
- **Accessibility Screen**: Configuración de accesibilidad
  - Modo oscuro / claro / alto contraste
  - Tamaño de fuente ajustable
  - Temas personalizados

### ⚠️ Pantallas Deshabilitadas (Requieren BD):
- Gestión de Troqueles
- Procesos
- Materiales
- Tiempos
- Consumos
- Reportes y Análisis

Estas pantallas muestran un mensaje indicando que requieren conexión a base de datos.

---

## 🎨 Características Técnicas

### Tecnologías Utilizadas:
- **Framework**: Flutter
- **UI Framework**: Fluent UI + Material Design
- **State Management**: Riverpod
- **Routing**: GoRouter
- **Charts**: FL Chart

### Demo con Datos Ficticios:
- Datos generados en memoria sin persistencia
- Providers stub para simular funcionalidades
- Login automático después de 5 segundos
- Temas personalizables (claro, oscuro, alto contraste)

---

## 🐛 Notas Importantes

1. **Sin Base de Datos**: Esta es una demostración pura. No hay conexión a base de datos.
2. **Datos Ficticios**: Todos los datos mostrados son inventados y se pierden al recargar.
3. **Propósito**: Demostrar capacidades de desarrollo Flutter y UI/UX.
4. **Accesibilidad**: Incluye configuración de accesibilidad (tema, tamaño de fuente, contraste).

---

## 📊 Estructura del Proyecto

```
lib/
├── main.dart                           # Punto de entrada
├── config/                              # Configuración
│   └── user_type.dart                  # Tipos de usuario
├── domain/
│   └── entities/                        # Modelos de datos
├── presentation/
│   ├── providers/                       # Providers Riverpod (stub_providers.dart)
│   ├── screens/
│   │   ├── login/loginScreen.dart       # ✅ Pantalla de login
│   │   ├── home_screen.dart             # ✅ Dashboard
│   │   ├── accessibility/               # ✅ Configuración de accesibilidad
│   │   └── [otros screens - deshabilitados]
│   └── widgets/                         # Widgets reutilizables
└── config/router.dart                   # Configuración de rutas
```

---

## 🚨 Troubleshooting

### "flutter: command not found"
```bash
# Agrega Flutter al PATH. Verifica la instalación de Flutter SDK
flutter --version
```

### "Chrome no se abre automáticamente"
```bash
# Abre manualmente Chrome e introduce esta URL:
http://localhost:PUERTO
```

### "La app tarda mucho en cargar"
- Primera ejecución: 2-3 minutos (normal)
- Recargas posteriores: 10-20 segundos

### "No veo cambios después de editar código"
```bash
# Usa hot reload
# Presiona 'r' en la terminal mientras la app está ejecutándose
```

---

## 📝 Cambios Realizados

✅ **Transformación de Smurfut Westrock a Elite Barber Shop**:
- Reemplazadas todas las referencias de la empresa anterior
- Nuevos temas visuales con emojis de peluquería (✂️)
- Datos ficticios de demostración
- Sistema de accesibilidad mejorado
- Compilación exitosa sin errores

---

## 📧 Contacto y Soporte

Para consultas sobre esta demostración, contacta al desarrollador.

---

**Última actualización**: Abril 2026
**Estado**: ✅ Compilación exitosa | ✅ Sin errores de análisis | ⏳ Demostrativo
