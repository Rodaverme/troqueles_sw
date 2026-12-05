// PROVIDERS STUB PARA DEMO
// Estos providers son stubs para evitar errores de compilación
// En una versión real, estos proveerían datos de una base de datos

import 'package:flutter_riverpod/flutter_riverpod.dart';

// General provider con datos ficticios
final generalProvider = StateProvider<Map<String, dynamic>>((ref) {
  return {
    'totalTiempo': 0,
    'totalCuchiEsc': 0,
    'totalDibCal': 0,
    'totalEncEng': 0,
  };
});

// Troquel provider con métodos stub
class _TroquelNotifier extends StateNotifier<List<dynamic>> {
  _TroquelNotifier() : super([]);

  void loadTroqueles() {
    state = [];
  }

  void addTroquel(dynamic troquel) {
    state = [...state, troquel];
  }
}

final troquelProvider =
    StateNotifierProvider<_TroquelNotifier, List<dynamic>>((ref) {
  return _TroquelNotifier();
});

// Proceso provider con métodos stub
class _ProcesoNotifier extends StateNotifier<List<dynamic>> {
  _ProcesoNotifier() : super([]);

  void loadProcesos() {
    state = [];
  }

  Future<List<dynamic>> cargarDatos() async {
    state = [];
    return state;
  }
}

final procesoProvider =
    StateNotifierProvider<_ProcesoNotifier, List<dynamic>>((ref) {
  return _ProcesoNotifier();
});

// Operario provider
final operarioProvider = StateProvider<List<dynamic>>((ref) => []);

// Material provider con métodos stub
class _MaterialNotifier extends StateNotifier<List<dynamic>> {
  _MaterialNotifier() : super([]);
  List<dynamic> selectedMaterials = [];

  void loadMateriales() {
    state = [];
  }

  void addMaterialToSelected(dynamic material) {
    selectedMaterials = [...selectedMaterials, material];
  }

  void clearSelectedMaterials() {
    selectedMaterials = [];
  }

  void addConsumoWithMaterials(dynamic consumo) {
    state = [...state, consumo];
  }
}

final materialProvider =
    StateNotifierProvider<_MaterialNotifier, List<dynamic>>((ref) {
  return _MaterialNotifier();
});

final selectedProcesoProvider = StateProvider<dynamic?>((ref) => null);
final selectedMaterialProvider = StateProvider<dynamic?>((ref) => null);

// Consumo provider con métodos stub
class _ConsumoNotifier extends StateNotifier<List<dynamic>> {
  _ConsumoNotifier() : super([]);

  void loadConsumos() {
    state = [];
  }

  void addConsumo(dynamic consumo) {
    state = [...state, consumo];
  }
}

final consumoProvider =
    StateNotifierProvider<_ConsumoNotifier, List<dynamic>>((ref) {
  return _ConsumoNotifier();
});

final consumoTablaProvider = StateProvider<List<dynamic>>((ref) => []);
