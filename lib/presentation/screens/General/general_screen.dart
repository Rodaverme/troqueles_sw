import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import 'package:elite_barber_shop/presentation/providers/general_provider.dart';
import 'package:elite_barber_shop/domain/entities/general_info.dart';

void copyToClipboard(List<GeneralInfo> data) {
  final buffer = StringBuffer();

  for (var row in data) {
    buffer.writeln(
      '${row.planta}\t'
      '${row.cliente}\t'
      '${row.ntroquel}\t'
      '${row.totalDibCal.toStringAsFixed(2)}\t'
      '${row.totalEncEng.toStringAsFixed(2)}\t'
      '${row.totalTiempo.toStringAsFixed(2)}\t'
      '${row.totalCuchiEsc.toStringAsFixed(2)}',
    );
  }

  Clipboard.setData(ClipboardData(text: buffer.toString()));
}

class _GeneralInfoDataSource extends DataTableSource {
  final List<GeneralInfo> rows;
  _GeneralInfoDataSource(this.rows);

  @override
  DataRow getRow(int index) {
    if (index >= rows.length) return const DataRow(cells: []);
    final row = rows[index];
    return DataRow(
      cells: [
        DataCell(Text(row.planta)),
        DataCell(Text(row.cliente)),
        DataCell(Text(row.ntroquel)),
        DataCell(Text(row.totalDibCal.toStringAsFixed(2))),
        DataCell(Text(row.totalEncEng.toStringAsFixed(2))),
        DataCell(Text(row.totalTiempo.toStringAsFixed(2))),
        DataCell(Text(row.totalCuchiEsc.toStringAsFixed(2))),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => rows.length;

  @override
  int get selectedRowCount => 0;
}

class GeneralInfoScreen extends ConsumerWidget {
  const GeneralInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generalInfoAsync = ref.watch(generalProvider);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock, size: 64, color: Colors.grey),
          const SizedBox(height: 20),
          const Text(
            'Esta pantalla requiere conexión a base de datos',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Text(
            'Datos ficticios: ${generalInfoAsync["totalTiempo"]}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );

    /* Código comentado - requiere AsyncValue
    return generalInfoAsync.when(
      data: (rows) {
        // Evita errores cuando no hay filas.
        final int rowCount = rows.length;
        // PaginatedDataTable no acepta 0; si no hay datos, usamos 1 (no mostrará filas).
        final int safeRowsPerPage =
            rowCount == 0 ? 1 : (rowCount < 10 ? rowCount : 10);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Resumen General de Troqueles',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  FilledButton(
                    onPressed:
                        rows.isEmpty ? null : () => copyToClipboard(rows),
                    child: const Text('Copiar'),
                  ),
                ],
              ),
            ),
            if (rows.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'No hay datos para mostrar.',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
              ),
            Expanded(
              child: PaginatedDataTable(
                columns: const [
                  DataColumn(label: Text('Planta')),
                  DataColumn(label: Text('Cliente')),
                  DataColumn(label: Text('N° Troquel')),
                  DataColumn(label: Text('Total Dib/Cal')),
                  DataColumn(label: Text('Total Enc/Eng')),
                  DataColumn(label: Text('Total Tiempo')),
                  DataColumn(label: Text('Total Cuchi/Esc')),
                ],
                source: _GeneralInfoDataSource(rows),
                // Valor seguro (nunca 0) para que el widget no lance asserts.
                rowsPerPage: safeRowsPerPage,
              ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
    );
    */
  }
}

