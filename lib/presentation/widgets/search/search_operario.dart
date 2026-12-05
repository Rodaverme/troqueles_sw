/* WIDGET DESHABILITADO - Requiere conexión a base de datos 
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/operario_provider.dart';

class SearchOperario extends ConsumerWidget {
  const SearchOperario({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Leer la lista de operarios de forma reactiva
    final operarios = ref.watch(operarioProvider);
    final operarioNotifier = ref.read(operarioProvider.notifier);

    // Escuchar cambios en la lista y recargar datos cuando haya modificaciones
    ref.listen(operarioProvider, (previous, next) {
      if (previous != next) {
        operarioNotifier.loadOperario();
      }
    });

    return SearchAnchor.bar(
      barHintText: 'Ingrese la ficha del Maestro Troquelero',
     
      suggestionsBuilder: (BuildContext context, SearchController controller) {
        final String input = controller.value.text.toLowerCase().trim();

        // Filtrar operarios segÃºn el texto ingresado
        final filteredOperarios = operarios.where((operario) {
          final fullName = 'ficha: ${operario.ficha} ${operario.nombre}'.toLowerCase();
          return fullName.contains(input);
        }).toList();

        // Si no hay resultados, mostrar un mensaje
        if (filteredOperarios.isEmpty) {
          return [
            const ListTile(
              title: Text('No se encontraron coincidencias'),
            ),
          ];
        }

        return filteredOperarios.map((operario) {
          return ListTile(
            title: Text('Ficha: ${operario.ficha} - ${operario.nombre}'),
            onTap: () {
              ref.read(selectedOperarioProvider.notifier).state = operario;
              controller.closeView(operario.ficha.toString());
              print('Texto enviado: ${operario.ficha}, ${operario.nombre}');
            },
          );
        }).toList();
      },
    );
  }
}

*/
