import 'package:flutter_test/flutter_test.dart';
import 'package:dentipharm_new/main.dart';
import 'package:dentipharm_new/data/pharmacology_data.dart';

void main() {
  test('Todo medicamento possui conteúdo completo na seção Saiba Mais', () {
    final names = medicineData.values.expand((list) => list).map((m) => m.name).toSet();
    final missing = names.where((n) => !pharmacologyData.containsKey(n)).toList();
    expect(missing, isEmpty, reason: 'Sem "Saiba Mais": $missing');

    for (final name in names) {
      final info = pharmacologyData[name]!;
      expect(info.drugClass.trim(), isNotEmpty, reason: name);
      expect(info.mechanism.trim(), isNotEmpty, reason: name);
      expect(info.pharmacodynamics.trim(), isNotEmpty, reason: name);
      expect(info.clinicalNotes.trim(), isNotEmpty, reason: name);
    }
  });
}
