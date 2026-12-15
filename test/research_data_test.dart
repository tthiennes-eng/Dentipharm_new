import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dentipharm_new/main.dart';
import 'package:dentipharm_new/data/research_data.dart';

void main() {
  test('Todo medicamento possui pesquisas relacionadas e referências verificadas', () {
    final names = medicineData.values.expand((list) => list).map((m) => m.name).toSet();
    final missing = names.where((n) => !researchData.containsKey(n)).toList();
    expect(missing, isEmpty, reason: 'Medicamentos sem Pesquisas Relacionadas: $missing');

    for (final name in names) {
      final studies = researchData[name]!;
      expect(
        studies.length,
        greaterThanOrEqualTo(2),
        reason: '$name deve possuir ao menos 2 pesquisas científicas',
      );
      for (final study in studies) {
        expect(study.summary.trim(), isNotEmpty, reason: 'Resumo vazio em $name');
        expect(study.reference.trim(), isNotEmpty, reason: 'Referência vazia em $name');
        expect(
          study.url,
          startsWith('https://pubmed.ncbi.nlm.nih.gov/'),
          reason: 'URL inválida em $name: ${study.url}',
        );
      }
    }
  });

  testWidgets('MedicineDetailPage exibe seções Pesquisas Relacionadas e Referências', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final sampleMedicine = medicineData.values.first.first;

    await tester.pumpWidget(
      MaterialApp(
        home: MedicineDetailPage(
          medicine: sampleMedicine,
          categoryColor: Colors.teal,
          favoritesService: FavoritesService(),
          onFavoriteChanged: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Saiba Mais'), findsOneWidget);
    expect(find.text('Pesquisas Relacionadas'), findsOneWidget);
    expect(find.text('Referências'), findsOneWidget);

    for (final tile in tester.widgetList<ExpansionTile>(find.byType(ExpansionTile))) {
      expect(tile.subtitle, isNull);
    }

    await tester.scrollUntilVisible(find.text('Pesquisas Relacionadas'), 200);
    await tester.tap(find.text('Pesquisas Relacionadas'));
    await tester.pumpAndSettle();

    final firstStudy = researchData[sampleMedicine.name]!.first;
    expect(find.text(firstStudy.summary), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Referências'), 200);
    await tester.tap(find.text('Referências'));
    await tester.pumpAndSettle();

    expect(find.text(firstStudy.reference), findsOneWidget);
  });
}
