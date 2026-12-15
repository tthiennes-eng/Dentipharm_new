// DentiPharm - Versão com Melhorias FASE 1
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:convert';
import 'screens/bibliography_page.dart';
import 'screens/onboarding_page.dart';
import 'screens/negatoscope_page.dart';
import 'data/pharmacology_data.dart';
import 'data/research_data.dart';
import 'package:flutter/services.dart';

// --- Variáveis e Configurações Globais ---

const Color primaryColor = Colors.teal;

final ColorScheme colorScheme = ColorScheme.fromSeed(
  seedColor: primaryColor,
  primary: primaryColor,
  brightness: Brightness.light,
);

final ColorScheme darkColorScheme = ColorScheme.fromSeed(
  seedColor: primaryColor,
  primary: primaryColor,
  brightness: Brightness.dark,
);

final ThemeData appTheme = ThemeData(
  colorScheme: colorScheme,
  appBarTheme: const AppBarTheme(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    elevation: 4,
    centerTitle: true,
  ),
  useMaterial3: true,
);

final ThemeData darkTheme = ThemeData(
  colorScheme: darkColorScheme,
  appBarTheme: const AppBarTheme(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    elevation: 4,
    centerTitle: true,
  ),
  cardTheme: const CardThemeData(
    elevation: 4,
    color: Color(0xFF2C2C2C),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    bodySmall: TextStyle(color: Colors.white70),
  ),
  useMaterial3: true,
);

// --- Estrutura de Dados ---

class MedicineCategory {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<MedicineCategory>? subcategories;
  final bool isProtocolCategory;

  const MedicineCategory({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.subcategories,
    this.isProtocolCategory = false,
  });

  bool get hasSubcategories => subcategories != null && subcategories!.isNotEmpty;
}

class Medicine {
  final String name;
  final String indication;
  final String posology;
  final String adverseReactions;
  final String interactions;
  final String contraindication;
  final List<String> commercialNames;

  const Medicine({
    required this.name,
    required this.indication,
    required this.posology,
    required this.adverseReactions,
    required this.interactions,
    required this.contraindication,
    this.commercialNames = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'indication': indication,
      'posology': posology,
      'adverseReactions': adverseReactions,
      'interactions': interactions,
      'contraindication': contraindication,
      'commercialNames': commercialNames,
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      name: map['name'] ?? '',
      indication: map['indication'] ?? '',
      posology: map['posology'] ?? '',
      adverseReactions: map['adverseReactions'] ?? '',
      interactions: map['interactions'] ?? '',
      contraindication: map['contraindication'] ?? '',
      commercialNames: List<String>.from(map['commercialNames'] ?? []),
    );
  }
}

class ClinicalProtocol {
  final String title;
  final String description;
  final IconData icon;
  final Map<String, String> steps;
  final List<String> prescriptions;

  const ClinicalProtocol({
    required this.title,
    required this.description,
    required this.icon,
    required this.steps,
    this.prescriptions = const [],
  });
}

// --- Serviços de Persistência ---

class FavoritesService {
  static const String _favoritesKey = 'favorites';

  Future<List<String>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getStringList(_favoritesKey) ?? [];
    } catch (e) {
      debugPrint('Erro ao carregar favoritos: $e');
      return [];
    }
  }

  Future<void> addFavorite(String medicineName) async {
    try {
      if (medicineName.isEmpty) {
        throw ArgumentError('Nome do medicamento não pode ser vazio');
      }
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      if (!favorites.contains(medicineName)) {
        favorites.add(medicineName);
        await prefs.setStringList(_favoritesKey, favorites);
      }
    } catch (e) {
      debugPrint('Erro ao adicionar favorito: $e');
      rethrow;
    }
  }

  Future<void> removeFavorite(String medicineName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      favorites.remove(medicineName);
      await prefs.setStringList(_favoritesKey, favorites);
    } catch (e) {
      debugPrint('Erro ao remover favorito: $e');
      rethrow;
    }
  }

  Future<bool> isFavorite(String medicineName) async {
    try {
      final favorites = await getFavorites();
      return favorites.contains(medicineName);
    } catch (e) {
      debugPrint('Erro ao verificar favorito: $e');
      return false;
    }
  }
}

class HistoryService {
  static const String _historyKey = 'history';
  static const int maxHistorySize = 20;

  Future<List<Map<String, dynamic>>> getHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = prefs.getStringList(_historyKey) ?? [];
      return jsonList.map((json) {
        try {
          return jsonDecode(json) as Map<String, dynamic>;
        } catch (e) {
          debugPrint('Erro ao decodificar item do histórico: $e');
          return <String, dynamic>{};
        }
      }).where((item) => item.isNotEmpty).toList();
    } catch (e) {
      debugPrint('Erro ao carregar histórico: $e');
      return [];
    }
  }

  Future<void> addToHistory(Medicine medicine, String categoryTitle, Color categoryColor) async {
    try {
      if (medicine.name.isEmpty) {
        throw ArgumentError('Nome do medicamento não pode ser vazio');
      }

      final prefs = await SharedPreferences.getInstance();
      final history = await getHistory();

      history.removeWhere((item) => item['name'] == medicine.name);
      history.insert(0, {
        'name': medicine.name,
        'indication': medicine.indication,
        'categoryTitle': categoryTitle,
        'categoryColor': categoryColor.toARGB32(),
        'timestamp': DateTime.now().toIso8601String(),
      });

      if (history.length > maxHistorySize) {
        history.removeRange(maxHistorySize, history.length);
      }

      final jsonList = history.map((item) => jsonEncode(item)).toList();
      await prefs.setStringList(_historyKey, jsonList);
    } catch (e) {
      debugPrint('Erro ao adicionar ao histórico: $e');
      rethrow;
    }
  }

  Future<void> clearHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_historyKey);
    } catch (e) {
      debugPrint('Erro ao limpar histórico: $e');
      rethrow;
    }
  }
}

// --- Dados ---

const List<MedicineCategory> categories = [
  MedicineCategory(
    title: 'Protocolos Farmacológicos',
    description: 'Guias para situações e doenças odontológicas comuns.',
    icon: Icons.article_rounded,
    color: Color(0xFF607D8B),
    isProtocolCategory: true,
  ),
  MedicineCategory(
    title: 'Analgésicos Opioides',
    description: 'Medicamentos potentes para dor intensa.',
    icon: Icons.local_hospital_rounded,
    color: Color(0xFFE53935),
  ),
  MedicineCategory(
    title: 'Analgésicos Não Opioides',
    description: 'Anti-inflamatórios e outros para dor leve a moderada.',
    icon: Icons.healing_rounded,
    color: Color(0xFF1E88E5),
  ),
  MedicineCategory(
    title: 'Controle do Medo e da Ansiedade',
    description: 'Protocolos para sedação e manejo da ansiedade odontológica.',
    icon: Icons.mood_rounded,
    color: Color(0xFF43A047),
  ),
  MedicineCategory(
    title: 'Anti-inflamatórios Esteroidais',
    description: 'Corticosteroides para redução de inflamação e edema.',
    icon: Icons.water_drop_rounded,
    color: Color(0xFFFF6F00),
  ),
  MedicineCategory(
    title: 'Anti-inflamatórios Não Esteroidais',
    description: 'AINEs para controle de dor e inflamação.',
    icon: Icons.medication_rounded,
    color: Color(0xFF00897B),
  ),
  MedicineCategory(
    title: 'Antibióticos',
    description: 'Tratamento e profilaxia de infecções bacterianas.',
    icon: Icons.medication_liquid_rounded,
    color: Color(0xFF5E35B1),
    subcategories: [
      MedicineCategory(
        title: 'Betalactâmicos',
        description: 'Penicilinas e cefalosporinas para infecções bacterianas.',
        icon: Icons.vaccines_rounded,
        color: Color(0xFF7B1FA2),
      ),
      MedicineCategory(
        title: 'Macrolídeos',
        description: 'Alternativa para alérgicos à penicilina.',
        icon: Icons.medical_information_rounded,
        color: Color(0xFF6A1B9A),
      ),
      MedicineCategory(
        title: 'Tetraciclinas',
        description: 'Antibióticos de amplo espectro.',
        icon: Icons.science_outlined,
        color: Color(0xFF4A148C),
      ),
      MedicineCategory(
        title: 'Clindamicinas',
        description: 'Eficaz contra anaeróbios e penetração óssea.',
        icon: Icons.local_pharmacy_rounded,
        color: Color(0xFF8E24AA),
      ),
      MedicineCategory(
        title: 'Metronidazol',
        description: 'Tratamento de infecções anaeróbicas.',
        icon: Icons.medication_outlined,
        color: Color(0xFF9C27B0),
      ),
    ],
  ),
  MedicineCategory(
    title: 'Antifúngicos',
    description: 'Tratamento de infecções fúngicas na cavidade oral.',
    icon: Icons.bubble_chart_rounded,
    color: Color(0xFFD32F2F),
  ),
  MedicineCategory(
    title: 'Antissépticos',
    description: 'Controle de infecções e higienização oral.',
    icon: Icons.clean_hands_rounded,
    color: Color(0xFF00796B),
  ),
];

const Map<String, List<Medicine>> medicineData = {
  'Analgésicos Não Opioides': [
    Medicine(
      name: 'Ibuprofeno',
      indication: 'Dor leve a moderada, febre, inflamação em geral (pós-cirúrgico, pulpite). É um AINE.',
      posology: 'Adultos: 400 mg a 600 mg a cada 6-8 horas. Dose máxima diária: 2400 mg.',
      adverseReactions: 'Distúrbios gastrointestinais (dor abdominal, náusea), úlceras, reações alérgicas, retenção hídrica. Risco cardiovascular.',
      interactions: 'Anticoagulantes (aumento do risco de sangramento), Diuréticos (redução do efeito), Lítio (aumento da toxicidade).',
      contraindication: 'Hipersensibilidade a AINEs ou AAS, úlcera péptica ativa, insuficiência renal ou hepática grave, terceiro trimestre de gravidez.',
      commercialNames: ['Advil', 'Alivium', 'Buscofem', 'Nurofen', 'Motrin'],
    ),
    Medicine(
      name: 'Paracetamol',
      indication: 'Dor leve e febre. Preferível em pacientes com risco gastrointestinal ou crianças.',
      posology: 'Adultos: 500 mg a 1000 mg a cada 4-6 horas. Dose máxima diária: 4000 mg.',
      adverseReactions: 'Hepatotoxicidade (em doses elevadas ou prolongadas), reações cutâneas raras.',
      interactions: 'Álcool (aumento do risco de hepatotoxicidade), Varfarina (pode potencializar o efeito anticoagulante).',
      contraindication: 'Hipersensibilidade ao Paracetamol. Insuficiência hepática grave ou doença hepática ativa.',
      commercialNames: ['Tylenol', 'Panadol', 'Ben-U-Ron', 'Tyflen', 'Cimegripe'],
    ),
    Medicine(
      name: 'Dipirona',
      indication: 'Dor e febre intensa. Espasmos e cólicas. Uso limitado devido a reações hematológicas.',
      posology: 'Adultos: 500 mg a 1000 mg a cada 6-8 horas. Dose máxima diária: 4000 mg.',
      adverseReactions: 'Agranulocitose (rara, mas grave), choque anafilático, hipotensão. Requer atenção especial.',
      interactions: 'Ciclosporina (redução dos níveis plasmáticos), Metotrexato (aumento da toxicidade).',
      contraindication: 'Hipersensibilidade a pirazolonas, agranulocitose prévia, insuficiência renal ou hepática grave, gravidez (primeiro e último trimestre).',
      commercialNames: ['Novalgina', 'Anador', 'Magnopyrol', 'Dipimed', 'Lisador'],
    ),
    Medicine(
      name: 'Naproxeno',
      indication: 'Dor e inflamação moderada a intensa. AINE com longa meia-vida, sendo ideal para posologia a cada 12 horas.',
      posology: 'Adultos: 500 mg inicial, seguido de 250 mg a cada 6-8 horas ou 500 mg a cada 12 horas. Dose máxima: 1250 mg/dia.',
      adverseReactions: 'Risco gastrointestinal (úlcera e sangramento), tontura e reações alérgicas. É um AINE.',
      interactions: 'Anticoagulantes (aumento do risco de sangramento), inibidores da ECA/BRA (redução do efeito anti-hipertensivo).',
      contraindication: 'Hipersensibilidade a AINEs, sangramento gastrointestinal ativo, insuficiência cardíaca grave. Terceiro trimestre de gravidez.',
      commercialNames: ['Flanax', 'Napronax', 'Naprosyn', 'Naxotec', 'Doriipro'],
    ),
    Medicine(
      name: 'Cetoprofeno',
      indication: 'Dor e inflamação aguda pós-operatória. É um AINE potente.',
      posology: 'Adultos: 50 mg a 100 mg a cada 6-8 horas. Dose máxima diária: 300 mg.',
      adverseReactions: 'Alto risco gastrointestinal, dispepsia, náusea. Deve ser usado com cautela em pacientes com histórico gástrico.',
      interactions: 'Outros AINEs (aumento de toxicidade gastrointestinal), Metotrexato (aumento da toxicidade).',
      contraindication: 'Asma induzida por AAS ou AINEs, insuficiência renal ou hepática grave, úlcera gastrointestinal ativa.',
      commercialNames: ['Profenid', 'Artrinid', 'Artrosil', 'Bi-Profenid', 'Flamador'],
    ),
    Medicine(
      name: 'Ácido Acetilsalicílico (AAS)',
      indication: 'Analgesia e antipirese em doses altas. Contraindicado no pós-operatório odontológico pelo risco de sangramento.',
      posology: 'Dor/Febre: 500 mg a 1000 mg a cada 4-6 horas. (Ação antiplaquetária: 81-325 mg/dia).',
      adverseReactions: 'Risco de sangramento (efeito antiplaquetário irreversível), irritação gástrica, Síndrome de Reye em crianças.',
      interactions: 'Anticoagulantes (aumento do risco de hemorragia), Álcool (aumento do risco de dano gástrico).',
      contraindication: 'Hipersensibilidade a salicilatos, úlcera péptica ativa, diátese hemorrágica, dengue (risco de Síndrome de Reye em crianças e adolescentes).',
      commercialNames: ['Aspirina', 'AAS', 'Melhoral', 'Bufferin', 'Somalgin Cardio'],
    ),
  ],
  'Analgésicos Opioides': [
    Medicine(
      name: 'Codeína',
      indication: 'Dor leve a moderada, frequentemente combinada com Paracetamol. Usada no tratamento de dor aguda pós-operatória quando AINEs não são suficientes.',
      posology: 'Adultos: 30-60 mg a cada 4-6 horas. Máximo de 360 mg/dia. Requer metabolização hepática.',
      adverseReactions: 'Constipação, náuseas, tontura, sedação, depressão respiratória (rara em doses terapêuticas). Risco de dependência.',
      interactions: 'Outros depressores do SNC (aumento da sedação), inibidores da MAO, inibidores e indutores do CYP2D6.',
      contraindication: 'Depressão respiratória grave, asma brônquica aguda, crianças < 12 anos. Metabolizadores ultrarrápidos (risco de toxicidade).',
      commercialNames: ['Codein', 'Paco', 'Tylex', 'Codex'],
    ),
    Medicine(
      name: 'Tramadol',
      indication: 'Dor moderada a grave. Possui mecanismo de ação duplo (opioide fraco e inibidor de recaptação de monoaminas).',
      posology: 'Adultos: 50-100 mg a cada 4-6 horas. Dose máxima de 400 mg/dia.',
      adverseReactions: 'Náuseas, vômitos, tontura, convulsões (em altas doses), risco de síndrome serotoninérgica.',
      interactions: 'Inibidores da recaptação de serotonina (risco de síndrome serotoninérgica), inibidores da MAO, Antidepressivos Tricíclicos.',
      contraindication: 'Intoxicação aguda por álcool ou drogas. Uso concomitante de inibidores da MAO (risco de crise hipertensiva ou serotoninérgica).',
      commercialNames: ['Tramal', 'Novotram', 'Anangor', 'Dorless', 'Megadol'],
    ),
    Medicine(
      name: 'Morfina',
      indication: 'Dor intensa aguda e crônica. Raramente usada em odontologia ambulatorial, mas padrão ouro para dor grave.',
      posology: 'Individualizada. Geralmente 10-30 mg a cada 4 horas (oral). Requer monitoramento.',
      adverseReactions: 'Depressão respiratória, sedação profunda, náuseas, vômitos, constipação, dependência física e psicológica.',
      interactions: 'Outros depressores do SNC (aumento da sedação e depressão respiratória), Inibidores da MAO.',
      contraindication: 'Depressão respiratória não monitorada, asma brônquica aguda grave, obstrução gastrointestinal conhecida ou suspeita.',
      commercialNames: ['Dimorf', 'Dolo Moff'],
    ),
    Medicine(
      name: 'Metadona',
      indication: 'Dor crônica grave e tratamento da dependência (desintoxicação). Possui meia-vida longa. Uso restrito e altamente controlado.',
      posology: 'Individualizada e ajustada pelo médico. Geralmente 2,5 a 10 mg a cada 8-12 horas.',
      adverseReactions: 'Prolongamento do intervalo QT (risco de arritmias), depressão respiratória, sedação, sudorese, náusea.',
      interactions: 'Medicamentos que prolongam o intervalo QT (risco de arritmia fatal), inibidores e indutores do CYP3A4/2B6.',
      contraindication: 'Depressão respiratória significativa, asma brônquica aguda. Uso em pacientes com hipersensibilidade conhecida.',
      commercialNames: ['Mytedom'],
    ),
  ],
  'Controle do Medo e da Ansiedade': [
    Medicine(
      name: 'Óxido Nitroso',
      indication: 'Sedação consciente inalatória. Alívio da ansiedade, medo e dor leve em procedimentos odontológicos. Rápido início e recuperação.',
      posology: 'Titulação individualizada. Concentração mantida usualmente entre 30% a 50% de Óxido Nitroso, misturada com Oxigênio.',
      adverseReactions: 'Náuseas, vômitos (raros se bem titulado), tontura. Uso prolongado ou altas concentrações: depressão respiratória.',
      interactions: 'Outros depressores do SNC (aumento da sedação), pacientes com enfisema, fibrose pulmonar (contraindicação relativa).',
      contraindication: 'Obstrução intestinal, pneumotórax, embolia gasosa, trauma craniano ou condições que envolvam espaços de ar aprisionado.',
      commercialNames: ['Kalinox'],
    ),
    Medicine(
      name: 'Diazepam',
      indication: 'Sedação oral para manejo da ansiedade pré-operatória e medo intenso. Pertence à classe dos Benzodiazepínicos.',
      posology: 'Adultos: 5-10 mg, 30 a 60 minutos antes do procedimento. A dose deve ser ajustada individualmente.',
      adverseReactions: 'Sonolência, ataxia (perda de coordenação), amnésia anterógrada, depressão respiratória (rara oralmente).',
      interactions: 'Álcool, outros depressores do SNC (potencialização da sedação), inibidores do CYP3A4 (aumento dos níveis plasmáticos).',
      contraindication: 'Insuficiência respiratória grave, miastenia gravis, apneia do sono, hipersensibilidade a benzodiazepínicos.',
      commercialNames: ['Valium', 'Compaz', 'Calmociteno', 'Dienpax'],
    ),
    Medicine(
      name: 'Midazolam',
      indication: 'Sedação consciente por via IV, oral ou sublingual. Início de ação rápido e curta duração. Requer monitoramento.',
      posology: 'Oral (Adultos): 7,5 - 15 mg, 30 min antes. IV: Titulação lenta e monitorada (0,5 a 2 mg).',
      adverseReactions: 'Depressão respiratória, amnésia anterógrada, hipoxemia. Requer suporte ventilatório em sedação profunda.',
      interactions: 'Inibidores do CYP3A4 (ex: antifúngicos azólicos) aumentam o efeito; outros depressores do SNC.',
      contraindication: 'Insuficiência respiratória grave, glaucoma agudo de ângulo fechado, choque, hipersensibilidade.',
      commercialNames: ['Dormicum', 'Versed', 'Hypnovel', 'Dormonid', 'Dormire'],
    ),
    Medicine(
      name: 'Triazolam',
      indication: 'Sedação oral eficaz para ansiedade pré-procedimento. Possui início rápido e duração muito curta, ideal para procedimentos curtos.',
      posology: 'Adultos: 0,125 a 0,25 mg, 1 hora antes do procedimento. Não exceder 0,5 mg.',
      adverseReactions: 'Amnésia anterógrada (comum), sedação excessiva, tontura, confusão mental.',
      interactions: 'Suco de Toranja (Grapefruit) e inibidores do CYP3A4 aumentam a sedação. Álcool e depressores do SNC.',
      contraindication: 'Uso concomitante com inibidores potentes do CYP3A (ex: cetoconazol, itraconazol). Hipersensibilidade a benzodiazepínicos.',
      commercialNames: ['Halcion', 'Onirium'],
    ),
    Medicine(
      name: 'Propranolol',
      indication: 'Manejo da ansiedade de desempenho (medo de agulhas, taquicardia) sem sedação, bloqueando os efeitos periféricos da adrenalina.',
      posology: 'Adultos: 10-40 mg, 1 hora antes da consulta. Contraindicado em pacientes com asma ou bradicardia.',
      adverseReactions: 'Bradicardia, hipotensão, fadiga, broncoespasmo (em asmáticos), insônia.',
      interactions: 'Bloqueadores do canal de cálcio (aumento da bradicardia), medicamentos que deprimem a função cardíaca.',
      contraindication: 'Asma brônquica, bradicardia sinusal, choque cardiogênico, insuficiência cardíaca descompensada, bloqueio atrioventricular de segundo ou terceiro grau.',
      commercialNames: ['Inderal', 'Rebaten', 'Dociton', 'Sumial'],
    ),
    Medicine(
      name: 'Hidroxizina',
      indication: 'Sedação leve a moderada, ansiolítica e antiemética. Útil como pré-medicação em crianças ou pacientes com ansiedade leve.',
      posology: 'Adultos: 25-50 mg, 30 a 60 minutos antes. Crianças: 0,6 mg/kg/dose.',
      adverseReactions: 'Sonolência, boca seca (efeito anticolinérgico), tontura.',
      interactions: 'Outros depressores do SNC (aumento da sedação), anticolinérgicos (potencialização da boca seca).',
      contraindication: 'Porfiria, gravidez inicial, prolongamento do intervalo QT conhecido. Uso concomitante com medicamentos que afetam o ritmo cardíaco.',
      commercialNames: ['Hixizine', 'Pruri-gran', 'Pergo', 'Drotizin'],
    ),
    Medicine(
      name: 'Prometazina',
      indication: 'Sedação e antiemético, com potente efeito sedativo. Usada como pré-medicação sedativa, especialmente em pediatria.',
      posology: 'Adultos: 25-50 mg, 30 a 60 minutos antes.',
      adverseReactions: 'Sedação intensa, boca seca, reações extrapiramidais (raras).',
      interactions: 'Álcool, outros sedativos, medicamentos que causam prolongamento do intervalo QT.',
      contraindication: 'Coma, depressão do SNC. Crianças menores de 2 anos (risco de depressão respiratória).',
      commercialNames: ['Fenergan', 'Profergan', 'Fenoprom', 'Pamergan'],
    ),
    Medicine(
      name: 'Cetamina',
      indication: 'Sedação profunda ou anestesia dissociativa. Uso restrito a ambientes controlados e por profissionais habilitados.',
      posology: 'Dose e via dependem do nível de sedação (IV, IM, nasal). Requer monitoramento avançado e suporte.',
      adverseReactions: 'Alucinações, aumento da frequência cardíaca e pressão arterial, sialorreia (aumento da salivação).',
      interactions: 'Depressores do SNC (potencialização do efeito), medicamentos que aumentam a pressão arterial e frequência cardíaca.',
      contraindication: 'Hipertensão arterial grave não controlada, doença cardiovascular grave, aneurisma, histórico de psicose ou hipertireoidismo não tratado.',
      commercialNames: ['Ketamin', 'Spravato', 'Ketalar', 'Cetamin'],
    ),
  ],
  'Betalactâmicos': [
    Medicine(
      name: 'Amoxicilina',
      indication: 'Primeira escolha para infecções odontogênicas. Espectro amplo contra bactérias gram-positivas e algumas gram-negativas.',
      posology: 'Adultos: 500 mg a cada 8 horas ou 875 mg a cada 12 horas por 7-10 dias. Profilaxia endocardite: 2g dose única 1h antes.',
      adverseReactions: 'Diarreia, náusea, rash cutâneo. Reações alérgicas (raras).',
      interactions: 'Contraceptivos orais (redução do efeito), Metotrexato (aumento da toxicidade).',
      contraindication: 'Hipersensibilidade a penicilinas. Mononucleose infecciosa (risco de rash).',
      commercialNames: ['Amoxil', 'Novocilin', 'Hiconcil', 'Moxiplus'],
    ),
    Medicine(
      name: 'Amoxicilina + Clavulanato',
      indication: 'Infecções resistentes ou graves. Clavulanato inibe beta-lactamases, ampliando espectro contra bactérias produtoras dessas enzimas.',
      posology: 'Adultos: 500 mg/125 mg a cada 8 horas ou 875 mg/125 mg a cada 12 horas por 7-10 dias.',
      adverseReactions: 'Diarreia (mais comum que amoxicilina isolada), náusea, candidíase oral.',
      interactions: 'Contraceptivos orais, Metotrexato, Varfarina.',
      contraindication: 'Hipersensibilidade a penicilinas, histórico de disfunção hepática associada a amoxicilina/clavulanato.',
      commercialNames: ['Clavulin BD', 'Clavoxil BD', 'Claxam'],
    ),
    Medicine(
      name: 'Cefalexina',
      indication: 'Cefalosporina de primeira geração. Alternativa para infecções leves a moderadas em alérgicos à penicilina (sem reação grave).',
      posology: 'Adultos: 500 mg a cada 6 horas ou 1g a cada 12 horas por 7-10 dias.',
      adverseReactions: 'Diarreia, náusea, rash cutâneo. Reação cruzada com penicilinas (5-10% dos alérgicos).',
      interactions: 'Metotrexato (aumento da toxicidade), Probenecida (aumento dos níveis de cefalexina).',
      contraindication: 'Hipersensibilidade a cefalosporinas. Cautela em alérgicos graves à penicilina.',
      commercialNames: ['Keflex', 'Cefacimed', 'Ceflexin', 'Keforal'],
    ),
    Medicine(
      name: 'Ampicilina',
      indication: 'Penicilina de amplo espectro. Usada em infecções odontogênicas e profilaxia de endocardite.',
      posology: 'Adultos: 500 mg a cada 6 horas por 7-10 dias. Profilaxia: 2g IM/IV 30-60 min antes do procedimento.',
      adverseReactions: 'Diarreia, náusea, rash cutâneo (especialmente em mononucleose).',
      interactions: 'Alopurinol (aumento do risco de rash), Contraceptivos orais.',
      contraindication: 'Hipersensibilidade a penicilinas, mononucleose.',
      commercialNames: ['Amplacilina', 'Neo Ampicilin', 'Ampicilab'],
    ),
  ],
  'Macrolídeos': [
    Medicine(
      name: 'Azitromicina',
      indication: 'Alternativa para alérgicos à penicilina. Macrolídeo com cobertura para gram-positivos e atípicos.',
      posology: 'Adultos: 500 mg no primeiro dia, seguido de 250 mg por 4 dias (total 5 dias). Ou 500 mg/dia por 3 dias.',
      adverseReactions: 'Náusea, diarreia, dor abdominal. Prolongamento do intervalo QT (raro).',
      interactions: 'Antiácidos (redução da absorção), medicamentos que prolongam QT, Varfarina.',
      contraindication: 'Hipersensibilidade a macrolídeos, doença hepática grave. Cautela em pacientes com arritmias.',
      commercialNames: ['Zithromax', 'Astro', 'Azi', 'Azimix'],
    ),
    Medicine(
      name: 'Eritromicina',
      indication: 'Alternativa para alérgicos à penicilina. Macrolídeo clássico, porém com mais efeitos gastrointestinais.',
      posology: 'Adultos: 250-500 mg a cada 6 horas por 7-10 dias.',
      adverseReactions: 'Náusea, vômito, diarreia, dor abdominal (muito comuns). Prolongamento do intervalo QT.',
      interactions: 'Medicamentos metabolizados pelo CYP3A4 (aumento dos níveis), Varfarina, Estatinas.',
      contraindication: 'Hipersensibilidade a macrolídeos, uso concomitante com pimozida ou terfenadina.',
      commercialNames: ['Eritrex', 'Ilosone', 'Stiemycin', 'Pantomicina'],
    ),
    Medicine(
      name: 'Claritromicina',
      indication: 'Macrolídeo com melhor tolerância gastrointestinal que eritromicina. Alternativa para alérgicos à penicilina.',
      posology: 'Adultos: 500 mg a cada 12 horas por 7-10 dias.',
      adverseReactions: 'Náusea, diarreia, alteração do paladar. Menor incidência que eritromicina.',
      interactions: 'Estatinas (risco de rabdomiólise), Varfarina, medicamentos que prolongam QT.',
      contraindication: 'Hipersensibilidade a macrolídeos, insuficiência hepática grave.',
      commercialNames: ['Klaricid', 'Bulansi', 'Clabat', 'Klacid'],
    ),
  ],
  'Tetraciclinas': [
    Medicine(
      name: 'Doxiciclina',
      indication: 'Antibiótico de amplo espectro. Útil em doença periodontal e infecções resistentes. Melhor tolerância gastrointestinal que tetraciclina.',
      posology: 'Adultos: 100 mg a cada 12 horas no primeiro dia, seguido de 100 mg/dia por 7-10 dias.',
      adverseReactions: 'Fotossensibilidade, náusea, candidíase. Pigmentação dentária (evitar em crianças < 8 anos).',
      interactions: 'Antiácidos, ferro, cálcio (redução da absorção), Varfarina.',
      contraindication: 'Gravidez, lactação, crianças < 8 anos (risco de pigmentação dentária). Hipersensibilidade a tetraciclinas.',
      commercialNames: ['Vibramicina', 'Doxiclin', 'Clordox'],
    ),
    Medicine(
      name: 'Minociclina',
      indication: 'Tetraciclina com excelente penetração tecidual. Usada em doença periodontal refratária.',
      posology: 'Adultos: 100-200 mg inicial, seguido de 100 mg a cada 12 horas.',
      adverseReactions: 'Tontura, vertigem (comum), fotossensibilidade, pigmentação cutânea/dentária.',
      interactions: 'Antiácidos, isotretinoína (aumento da pressão intracraniana), Varfarina.',
      contraindication: 'Gravidez, lactação, crianças < 8 anos. Hipersensibilidade a tetraciclinas.',
      commercialNames: ['Minocin', 'Dynacin', 'Solodyn'],
    ),
    Medicine(
      name: 'Tetraciclina',
      indication: 'Antibiótico de amplo espectro. Uso em doença periodontal. Atualmente menos utilizada devido a alternativas com melhor perfil.',
      posology: 'Adultos: 250-500 mg a cada 6 horas por 7-10 dias.',
      adverseReactions: 'Distúrbios gastrointestinais, fotossensibilidade, pigmentação dentária.',
      interactions: 'Antiácidos, leite, ferro, cálcio (redução significativa da absorção).',
      contraindication: 'Gravidez, lactação, crianças < 8 anos. Insuficiência renal grave.',
      commercialNames: ['Tetraclin', 'Tetramed', 'Parenzyme Tetraciclina'],
    ),
  ],
  'Clindamicinas': [
    Medicine(
      name: 'Clindamicina',
      indication: 'Infecções anaeróbicas e em alérgicos à penicilina. Excelente penetração óssea. Eficaz em abscessos odontogênicos.',
      posology: 'Adultos: 300 mg a cada 6-8 horas por 7-10 dias. Profilaxia endocardite: 600 mg dose única 1h antes.',
      adverseReactions: 'Diarreia (comum), colite pseudomembranosa (grave, por C. difficile). Náusea.',
      interactions: 'Bloqueadores neuromusculares (potencialização), Eritromicina (antagonismo).',
      contraindication: 'Hipersensibilidade, histórico de colite associada a antibióticos. Cautela em doença gastrointestinal.',
      commercialNames: ['Dalacin C', 'Cleocin', 'Clindacina'],
    ),
    Medicine(
      name: 'Clindamicina (Tópica)',
      indication: 'Aplicação tópica em doença periodontal localizada. Uso adjuvante à raspagem e alisamento radicular.',
      posology: 'Aplicação local conforme orientação do fabricante. Geralmente gel a 1% aplicado em bolsas periodontais.',
      adverseReactions: 'Irritação local leve, sabor amargo.',
      interactions: 'Mínimas quando usado topicamente.',
      contraindication: 'Hipersensibilidade à clindamicina.',
      commercialNames: ['Cleocin T', 'Clindacne', 'Clinagel'],
    ),
  ],
  'Metronidazol': [
    Medicine(
      name: 'Metronidazol',
      indication: 'Tratamento de infecções anaeróbicas. Frequentemente combinado com amoxicilina em infecções mistas e doença periodontal agressiva.',
      posology: 'Adultos: 500 mg a cada 8 horas por 7-10 dias. Pode ser usado em combinação com amoxicilina (500mg 8/8h).',
      adverseReactions: 'Gosto metálico, náusea, urina escurecida. Neuropatia periférica (uso prolongado).',
      interactions: 'Álcool (efeito dissulfiram - náusea, vômito), Varfarina (aumento do efeito anticoagulante), Lítio.',
      contraindication: 'Hipersensibilidade, primeiro trimestre de gravidez. Evitar álcool durante tratamento e 48h após.',
      commercialNames: ['Flagyl', 'Helmizol', 'Meflagin', 'Metrobacter'],
    ),
    Medicine(
      name: 'Metronidazol (Gel)',
      indication: 'Uso tópico em doença periodontal. Aplicação local em bolsas periodontais.',
      posology: 'Gel a 25% aplicado em bolsas periodontais. Aplicação conforme protocolo clínico.',
      adverseReactions: 'Irritação local leve, sabor desagradável.',
      interactions: 'Mínimas quando usado topicamente.',
      contraindication: 'Hipersensibilidade ao metronidazol.',
      commercialNames: ['Flagyl Gel', 'Rozex'],
    ),
  ],
  'Antifúngicos': [
    Medicine(
      name: 'Nistatina',
      indication: 'Tratamento de candidíase oral (sapinho). Antifúngico tópico de primeira escolha para infecções superficiais por Candida.',
      posology: 'Adultos: 100.000 UI (1 mL) 4x ao dia, bochechar e deglutir. Uso por 7-14 dias ou até 48h após resolução dos sintomas.',
      adverseReactions: 'Náusea, vômito, diarreia (raros). Irritação oral leve.',
      interactions: 'Mínimas interações sistêmicas (absorção oral negligenciável).',
      contraindication: 'Hipersensibilidade à nistatina.',
      commercialNames: ['Micostatin', 'Albistin', 'Canditrat'],
    ),
    Medicine(
      name: 'Fluconazol',
      indication: 'Candidíase oral, esofágica ou sistêmica. Antifúngico sistêmico de escolha em infecções mais graves ou refratárias.',
      posology: 'Adultos: 200 mg dose inicial, seguido de 100 mg/dia por 7-14 dias. Infecções graves: até 400 mg/dia.',
      adverseReactions: 'Náusea, diarreia, cefaleia, elevação de enzimas hepáticas.',
      interactions: 'Varfarina (aumento do efeito anticoagulante), Estatinas (risco de miopatia), medicamentos metabolizados pelo CYP3A4.',
      contraindication: 'Hipersensibilidade a azóis, uso concomitante com terfenadina ou cisaprida. Cautela em disfunção hepática.',
      commercialNames: ['Zoltec', 'Diflucan', 'Pronazol'],
    ),
    Medicine(
      name: 'Itraconazol',
      indication: 'Candidíase oral refratária, aspergilose oral (rara). Antifúngico de amplo espectro.',
      posology: 'Adultos: 100-200 mg/dia por 7-14 dias. Solução oral tem melhor absorção que cápsulas para candidíase oral.',
      adverseReactions: 'Náusea, diarreia, hepatotoxicidade, insuficiência cardíaca (uso prolongado).',
      interactions: 'Múltiplas interações via CYP3A4: Estatinas, Digoxina, Anticoagulantes, Bloqueadores de canal de cálcio.',
      contraindication: 'Insuficiência cardíaca, hipersensibilidade a azóis, uso com medicamentos que prolongam QT.',
      commercialNames: ['Sporanox', 'Itraspor', 'Traxonol'],
    ),
    Medicine(
      name: 'Miconazol (Gel Oral)',
      indication: 'Candidíase oral. Antifúngico tópico alternativo à nistatina com ação local.',
      posology: 'Adultos: Aplicar 2,5 mL (1 colher medida) 4x ao dia após as refeições. Reter na boca antes de deglutir.',
      adverseReactions: 'Náusea, vômito, alteração do paladar.',
      interactions: 'Varfarina (aumento do efeito anticoagulante mesmo em uso tópico).',
      contraindication: 'Hipersensibilidade a imidazóis, disfunção hepática grave.',
      commercialNames: ['Daktarin Gel Oral', 'Fungisdin Gel Oral'],
    ),
  ],
  'Antissépticos': [
    Medicine(
      name: 'Clorexidina 0,12%',
      indication: 'Antisséptico oral padrão-ouro. Controle de placa bacteriana, gengivite, pré e pós-operatório. Amplo espectro antimicrobiano.',
      posology: 'Adultos: Bochechar 15 mL por 30-60 segundos, 2x ao dia. Não enxaguar com água após uso. Evitar ingestão de alimentos por 30 min.',
      adverseReactions: 'Manchamento dentário (reversível), alteração do paladar, descamação mucosa (uso prolongado).',
      interactions: 'Redução da eficácia com dentifrícios contendo lauril sulfato de sódio (aguardar 30 min entre usos).',
      contraindication: 'Hipersensibilidade à clorexidina. Uso prolongado (>4 semanas) sem orientação.',
      commercialNames: ['Periogard', 'Clinexidin', 'Riohex Gard'],
    ),
    Medicine(
      name: 'Peróxido de Hidrogênio 3%',
      indication: 'Antisséptico leve, hemostático local, limpeza de feridas orais. Ação oxidante contra anaeróbios.',
      posology: 'Diluir 50% em água. Bochechar 2-3x ao dia. Não usar puro (risco de irritação). Uso limitado a 7 dias.',
      adverseReactions: 'Irritação mucosa, sensação de queimação, hiperplasia gengival (uso prolongado).',
      interactions: 'Nenhuma significativa.',
      contraindication: 'Feridas profundas ou cavidades fechadas (risco de embolização). Não usar em concentrações >3%.',
      commercialNames: ['Água Oxigenada 10 Volumes', 'ÊXODO', 'Aaron Brands'],
    ),
    Medicine(
      name: 'Povidona-Iodo 10%',
      indication: 'Antisséptico pré-operatório de amplo espectro (bactérias, fungos, vírus). Usado em cirurgias e emergências.',
      posology: 'Diluir a 1% (1:10 em água). Bochechar por 30 segundos antes de procedimentos cirúrgicos.',
      adverseReactions: 'Manchamento temporário, sabor metálico, reações alérgicas (raras).',
      interactions: 'Lítio (aumento dos níveis). Não usar concomitantemente com antissépticos contendo peróxido.',
      contraindication: 'Hipersensibilidade ao iodo, hipertireoidismo, gravidez (uso sistêmico). Cautela em disfunção tireoidiana.',
      commercialNames: ['PVPI Tintura', 'Iodopovidona', 'Antisséptico Iodopovidona Needs'],
    ),
  ],
  'Anti-inflamatórios Esteroidais': [
    Medicine(
      name: 'Dexametasona',
      indication: 'Corticosteroide potente para controle de edema e inflamação pós-operatória em cirurgias orais. Prevenção de trismo e edema facial.',
      posology: 'Adultos: 4-8 mg dose única pré-operatória (IM ou IV) ou 4 mg VO a cada 6-8 horas por 1-3 dias. Dose máxima: 24 mg/dia.',
      adverseReactions: 'Hiperglicemia, hipertensão, retenção hídrica, supressão adrenal (uso prolongado), distúrbios gastrointestinais, imunossupressão.',
      interactions: 'AINEs (aumento do risco de úlcera gástrica), Anticoagulantes (redução do efeito), Antidiabéticos (hiperglicemia), Vacinas (redução da resposta imune).',
      contraindication: 'Infecções fúngicas sistêmicas, hipersensibilidade. Cautela em diabetes, hipertensão, úlcera péptica, osteoporose, imunossupressão.',
      commercialNames: ['Decadron', 'Dexason', 'Maxidex'],
    ),
    Medicine(
      name: 'Prednisona',
      indication: 'Corticosteroide para redução de inflamação e edema em procedimentos cirúrgicos orais e condições inflamatórias agudas.',
      posology: 'Adultos: 20-60 mg/dia em dose única ou dividida por 3-7 dias, com redução gradual da dose. Dose inicial: 40-60 mg em casos agudos.',
      adverseReactions: 'Ganho de peso, retenção hídrica, hiperglicemia, hipertensão, distúrbios do sono, supressão adrenal (uso prolongado).',
      interactions: 'AINEs (aumento do risco gastrointestinal), Anticoagulantes, Diuréticos (hipocalemia), Antidiabéticos.',
      contraindication: 'Infecções sistêmicas não controladas, úlcera péptica ativa, psicose aguda. Cautela em diabetes, hipertensão, osteoporose.',
      commercialNames: ['Meticorten', 'Prednisona EMS', 'Corticoide'],
    ),
    Medicine(
      name: 'Betametasona',
      indication: 'Corticosteroide de alta potência para controle de edema e inflamação pós-cirúrgica. Similar à dexametasona em eficácia.',
      posology: 'Adultos: 4-8 mg dose única pré-operatória (IM) ou 2-4 mg VO a cada 12-24 horas por 2-3 dias.',
      adverseReactions: 'Hiperglicemia, hipertensão, retenção hídrica, supressão adrenal (uso prolongado), imunossupressão.',
      interactions: 'AINEs (risco de úlcera), Anticoagulantes, Antidiabéticos (resistência à insulina), Diuréticos.',
      contraindication: 'Infecções fúngicas sistêmicas, hipersensibilidade. Cautela em diabetes, hipertensão, úlcera péptica.',
      commercialNames: ['Celestone', 'Diprospan', 'Betatrinta'],
    ),
    Medicine(
      name: 'Metilprednisolona',
      indication: 'Corticosteroide para tratamento de inflamação e edema severos. Usado em cirurgias complexas e condições inflamatórias agudas.',
      posology: 'Adultos: 40-120 mg IM dose única pré-operatória ou 16-32 mg VO divididos em 2-4 doses por 3-5 dias.',
      adverseReactions: 'Retenção hídrica, hiperglicemia, hipertensão, distúrbios gastrointestinais, supressão adrenal.',
      interactions: 'AINEs, Anticoagulantes, Antidiabéticos, Diuréticos (hipocalemia), Vacinas.',
      contraindication: 'Infecções sistêmicas não controladas, hipersensibilidade. Cautela em diabetes, hipertensão, úlcera péptica.',
      commercialNames: ['Solu-Medrol', 'Medrol', 'Depo-Medrol'],
    ),
    Medicine(
      name: 'Hidrocortisona',
      indication: 'Corticosteroide de menor potência usado em inflamações leves a moderadas. Também usado em reposição adrenal.',
      posology: 'Adultos: 100-500 mg IM/IV dose única para situações agudas. Oral: 20-240 mg/dia divididos em 2-4 doses por curto período.',
      adverseReactions: 'Retenção hídrica, hiperglicemia, hipertensão, distúrbios eletrolíticos.',
      interactions: 'AINEs, Anticoagulantes, Antidiabéticos, Diuréticos.',
      contraindication: 'Infecções sistêmicas não controladas. Cautela em diabetes, hipertensão, úlcera péptica.',
      commercialNames: ['Solu-Cortef', 'Cortisonal', 'Fostril'],
    ),
    Medicine(
      name: 'Triancinolona',
      indication: 'Corticosteroide de ação intermediária usado em lesões orais inflamatórias, úlceras aftosas e líquen plano oral.',
      posology: 'Tópica: Pasta oral 0,1% aplicada 2-3x ao dia. Injetável: 10-40 mg intralesional para lesões localizadas.',
      adverseReactions: 'Atrofia mucosa (uso prolongado), candidíase oral, retardo na cicatrização.',
      interactions: 'Mínimas quando usado topicamente. Sistêmico: AINEs, Anticoagulantes.',
      contraindication: 'Infecções fúngicas orais não tratadas, hipersensibilidade. Cautela em diabetes.',
      commercialNames: ['Omcilon-A Orabase', 'Nasacort', 'Kenalog'],
    ),
  ],
  'Anti-inflamatórios Não Esteroidais': [
    Medicine(
      name: 'Ibuprofeno',
      indication: 'AINE de primeira linha para dor e inflamação leve a moderada pós-operatória. Eficaz em procedimentos cirúrgicos menores.',
      posology: 'Adultos: 400-600 mg a cada 6-8 horas. Dose máxima: 2400 mg/dia. Tomar com alimentos para reduzir irritação gástrica.',
      adverseReactions: 'Dispepsia, náusea, dor abdominal, úlcera gástrica (uso prolongado), risco cardiovascular (uso crônico).',
      interactions: 'Anticoagulantes (aumento do risco de sangramento), Diuréticos (redução do efeito), Lítio, Metotrexato.',
      contraindication: 'Hipersensibilidade a AINEs, úlcera péptica ativa, sangramento gastrointestinal, insuficiência renal ou hepática grave, terceiro trimestre de gravidez.',
      commercialNames: ['Advil', 'Alivium', 'Buscofem', 'Nurofen', 'Motrin'],
    ),
    Medicine(
      name: 'Naproxeno',
      indication: 'AINE de longa duração para dor e inflamação moderada a intensa. Ideal para posologia a cada 12 horas.',
      posology: 'Adultos: 500 mg dose inicial, seguido de 250-500 mg a cada 12 horas. Dose máxima: 1250 mg/dia.',
      adverseReactions: 'Risco gastrointestinal elevado (úlcera, sangramento), tontura, cefaleia, reações alérgicas.',
      interactions: 'Anticoagulantes, Inibidores da ECA/BRA (redução do efeito anti-hipertensivo), Metotrexato.',
      contraindication: 'Hipersensibilidade a AINEs, sangramento gastrointestinal ativo, insuficiência cardíaca grave, terceiro trimestre de gravidez.',
      commercialNames: ['Flanax', 'Napronax', 'Naprosyn', 'Naxotec', 'Doriipro'],
    ),
    Medicine(
      name: 'Diclofenaco',
      indication: 'AINE potente para dor e inflamação pós-operatória. Eficaz em cirurgias orais e dor aguda.',
      posology: 'Adultos: 50 mg a cada 8 horas ou 75 mg a cada 12 horas. Dose máxima: 150 mg/dia. Disponível em formas oral, IM e tópica.',
      adverseReactions: 'Alto risco gastrointestinal e cardiovascular, elevação de enzimas hepáticas, tontura, cefaleia.',
      interactions: 'Anticoagulantes, Antihipertensivos (redução do efeito), Metotrexato, Lítio.',
      contraindication: 'Hipersensibilidade a AINEs, úlcera péptica ativa, insuficiência cardíaca, doença cardiovascular grave, terceiro trimestre de gravidez.',
      commercialNames: ['Cataflam', 'Voltaren', 'Torsilax', 'Alginac'],
    ),
    Medicine(
      name: 'Cetoprofeno',
      indication: 'AINE potente para dor e inflamação aguda pós-operatória. Uso em cirurgias de alta complexidade.',
      posology: 'Adultos: 50-100 mg a cada 6-8 horas. Dose máxima: 300 mg/dia. Disponível em formas oral e IM.',
      adverseReactions: 'Alto risco gastrointestinal, dispepsia, náusea, tontura. Maior risco que ibuprofeno.',
      interactions: 'Outros AINEs (aumento da toxicidade), Anticoagulantes, Metotrexato, Anti-hipertensivos.',
      contraindication: 'Asma induzida por AINEs, úlcera gastrointestinal ativa, insuficiência renal ou hepática grave.',
      commercialNames: ['Profenid', 'Artrinid', 'Artrosil', 'Bi-Profenid', 'Flamador'],
    ),
    Medicine(
      name: 'Nimesulida',
      indication: 'AINE seletivo para COX-2 com ação anti-inflamatória e analgésica. Usado em dor e inflamação pós-operatória.',
      posology: 'Adultos: 100 mg a cada 12 horas. Dose máxima: 200 mg/dia. Uso limitado a 15 dias devido ao risco hepático.',
      adverseReactions: 'Hepatotoxicidade (risco significativo), dispepsia, náusea, tontura. Requer monitoramento hepático.',
      interactions: 'Anticoagulantes, Antidiabéticos, Outros hepatotóxicos (aumento do risco).',
      contraindication: 'Doença hepática, histórico de hepatotoxicidade por nimesulida, úlcera péptica ativa, gravidez e lactação.',
      commercialNames: ['Cimelide', 'Nisulid', 'Maxsulid', 'Scaflam'],
    ),
    Medicine(
      name: 'Meloxicam',
      indication: 'AINE seletivo para COX-2 com menor risco gastrointestinal. Dor e inflamação em procedimentos cirúrgicos.',
      posology: 'Adultos: 7,5-15 mg uma vez ao dia. Dose máxima: 15 mg/dia.',
      adverseReactions: 'Menor risco gastrointestinal que AINEs não seletivos, mas ainda presente. Tontura, cefaleia, edema.',
      interactions: 'Anticoagulantes, Diuréticos, Anti-hipertensivos (redução do efeito), Metotrexato.',
      contraindication: 'Hipersensibilidade a AINEs, úlcera péptica ativa, insuficiência renal ou hepática grave, gravidez.',
      commercialNames: ['Movalis', 'Bioflac', 'Artritec', 'Melocox'],
    ),
    Medicine(
      name: 'Piroxicam',
      indication: 'AINE de longa duração (meia-vida de 50 horas). Dor e inflamação crônica. Uso limitado em odontologia devido ao perfil de segurança.',
      posology: 'Adultos: 20 mg uma vez ao dia. Dose máxima: 20 mg/dia.',
      adverseReactions: 'Alto risco gastrointestinal (maior que outros AINEs), úlcera, sangramento, reações cutâneas.',
      interactions: 'Anticoagulantes (risco elevado de sangramento), Lítio, Metotrexato.',
      contraindication: 'Úlcera péptica ativa, sangramento gastrointestinal, insuficiência renal grave, gravidez, idosos (risco aumentado).',
      commercialNames: ['Feldene', 'Floxicam', 'Farmoxicam'],
    ),
    Medicine(
      name: 'Etoricoxib',
      indication: 'AINE seletivo para COX-2. Dor e inflamação pós-operatória com menor risco gastrointestinal que AINEs tradicionais.',
      posology: 'Adultos: 60-120 mg uma vez ao dia. Uso agudo: 90-120 mg por até 8 dias.',
      adverseReactions: 'Menor risco gastrointestinal, mas risco cardiovascular presente. Edema, hipertensão, cefaleia.',
      interactions: 'Anticoagulantes, Anti-hipertensivos, Contraceptivos orais.',
      contraindication: 'Doença cardiovascular grave, hipertensão não controlada, insuficiência cardíaca, insuficiência hepática grave.',
      commercialNames: ['Arcoxia', 'Exinef', 'Nucoxia', 'Hetori'],
    ),
    Medicine(
      name: 'Celecoxib',
      indication: 'AINE seletivo para COX-2 com perfil gastrointestinal favorável. Dor e inflamação em pacientes com risco gastrointestinal.',
      posology: 'Adultos: 200 mg/dia em dose única ou dividida (100 mg 2x/dia). Dose máxima: 400 mg/dia para dor aguda.',
      adverseReactions: 'Risco cardiovascular (uso prolongado), cefaleia, dispepsia (menor que AINEs tradicionais), edema.',
      interactions: 'Anticoagulantes, Anti-hipertensivos, Fluconazol (aumento dos níveis de celecoxib).',
      contraindication: 'Alergia a sulfonamidas, doença cardiovascular grave, insuficiência renal ou hepática grave, terceiro trimestre de gravidez.',
      commercialNames: ['Celebra', 'Cibex', 'Dicoxibe', 'Ducox'],
    ),
  ],
};

const List<ClinicalProtocol> protocolData = [
  ClinicalProtocol(
    title: 'Pulpite Irreversível',
    description: 'Tratamento de urgência para inflamação pulpar aguda.',
    icon: Icons.priority_high_rounded,
    steps: {
      'Diagnóstico': 'Dor aguda, espontânea, pulsátil, que aumenta com calor.',
      'Anestesia': 'Anestesia local eficaz para bloqueio da dor.',
      'Acesso e Pulpectomia': 'Abertura do dente, remoção do tecido pulpar e irrigação.',
      'Medicação Intracanal': 'Curativo de demora com pasta de hidróxido de cálcio.',
    },
    prescriptions: [
      'Ibuprofeno 600mg a cada 6-8h para controle da dor inflamatória.',
      'Amoxicilina 500mg a cada 8h por 7 dias (se houver sinais de infecção sistêmica).',
    ],
  ),
  ClinicalProtocol(
    title: 'Dor Pós-operatória',
    description: 'Manejo da dor após procedimentos cirúrgicos.',
    icon: Icons.healing_rounded,
    steps: {
      'Prevenção': 'Administração de AINE ou corticoide 1h antes do procedimento.',
      'Controle (Leve a Moderada)': 'Prescrição de AINEs ou analgésicos em horários fixos nas primeiras 48h.',
      'Controle (Moderada a Grave)': 'Associação de AINE com analgésico de ação central (opioide fraco).',
      'Medidas não-farmacológicas': 'Aplicação de gelo, repouso, dieta líquida/pastosa.',
    },
    prescriptions: [
      'Dexametasona 4mg (1h antes) para prevenir edema.',
      'Ibuprofeno 600mg a cada 6h (iniciar antes do fim da anestesia).',
      'Paracetamol 750mg + Codeína 30mg a cada 6-8h, se a dor for intensa.',
    ],
  ),
  ClinicalProtocol(
    title: 'Abscesso Periapical Agudo',
    description: 'Infecção aguda na região do ápice da raiz dentária.',
    icon: Icons.bug_report_rounded,
    steps: {
      'Diagnóstico': 'Dor intensa, pulsátil, sensibilidade à percussão, edema localizado, possível presença de fístula.',
      'Drenagem': 'Estabelecer via de drenagem do exsudato purulento, via canal ou incisão.',
      'Controle da Infecção': 'Antibioticoterapia sistêmica se houver envolvimento sistêmico (febre, linfadenopatia).',
      'Tratamento Endodôntico': 'Realizar o tratamento de canal para eliminar a fonte da infecção.',
    },
    prescriptions: [
      'Amoxicilina 500mg a cada 8h por 7 dias (primeira escolha).',
      'Clindamicina 300mg a cada 6h (para alérgicos à penicilina).',
      'Metronidazol 250mg associado (se infecção por anaeróbios for severa).',
      'Dipirona 1g a cada 6h para controle da dor.',
    ],
  ),
  ClinicalProtocol(
    title: 'Candidíase Oral',
    description: 'Infecção fúngica, comum em imunocomprometidos e usuários de próteses.',
    icon: Icons.bubble_chart_rounded,
    steps: {
      'Diagnóstico': 'Presença de placas brancas removíveis na mucosa oral (pseudomembranosa) ou áreas vermelhas e doloridas (eritematosa).',
      'Fatores Predisponentes': 'Identificar e corrigir fatores como má higiene de próteses, xerostomia ou uso de corticoides inalatórios.',
      'Tratamento Tópico': 'Uso de antifúngicos tópicos como primeira escolha.',
      'Tratamento Sistêmico': 'Reservado para casos mais graves, recorrentes ou que não respondem ao tratamento tópico.',
    },
    prescriptions: [
      'Nistatina (suspensão oral) 100.000 UI/mL, bochechar e engolir, 4x ao dia.',
      'Miconazol (gel oral) aplicar na área afetada 4x ao dia.',
      'Fluconazol 100-200mg/dia por 7-14 dias para casos sistêmicos.',
    ],
  ),
  ClinicalProtocol(
    title: 'Gengivite',
    description: 'Inflamação da gengiva causada por placa bacteriana.',
    icon: Icons.bloodtype_rounded,
    steps: {
      'Diagnóstico': 'Gengiva avermelhada, edemaciada e com sangramento à sondagem.',
      'Tratamento': 'Remoção profissional da placa e cálculo (profilaxia).',
      'Manutenção': 'Instrução de higiene oral para o paciente (escovação e fio dental).',
    },
    prescriptions: [
      'Clorexidina 0,12% para bochecho, 2x ao dia, por até 14 dias em casos específicos de inflamação severa.',
    ],
  ),
  ClinicalProtocol(
    title: 'Estomatite Aftosa Recorrente',
    description: 'Úlceras dolorosas (aftas) na mucosa oral.',
    icon: Icons.flare_rounded,
    steps: {
      'Diagnóstico': 'Baseado na aparência clínica das lesões (úlceras rasas, amareladas, com halo vermelho).',
      'Tratamento Sintomático': 'Foco no alívio da dor e aceleração da cicatrização.',
      'Prevenção': 'Identificar e evitar fatores desencadeantes, se possível (trauma, estresse, certos alimentos).',
    },
    prescriptions: [
      'Corticosteroides tópicos (ex: Triancinolona em orabase) para aplicar sobre a lesão.',
      'Anestésicos tópicos (ex: Benzocaína) para alívio imediato da dor.',
      'Bochechos com Clorexidina 0,12% para prevenir infecção secundária.',
    ],
  ),
  ClinicalProtocol(
    title: 'Profilaxia Antibiótica',
    description: 'Prevenção de endocardite infecciosa em pacientes de risco.',
    icon: Icons.shield_rounded,
    steps: {
      'Indicação': 'Pacientes com alto risco: próteses valvares cardíacas, endocardite prévia, algumas cardiopatias congênitas.',
      'Procedimentos': 'Todos os procedimentos que envolvam manipulação de tecido gengival ou região periapical.',
      'Dose': 'Administração de antibiótico em dose única, 30-60 minutos antes do procedimento.',
    },
    prescriptions: [
      'Amoxicilina 2g (dose única).',
      'Alternativa (alérgicos): Clindamicina 600mg ou Azitromicina 500mg.',
    ],
  ),
];

// --- Widget Principal ---

void main() {
  runApp(const DentiPharm());
}

class DentiPharm extends StatefulWidget {
  const DentiPharm({super.key});

  @override
  State<DentiPharm> createState() => _DentiPharmState();
}

class _DentiPharmState extends State<DentiPharm> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _isLoading = true;
  bool _showOnboarding = false;

  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    final hasCompletedOnboarding = prefs.getBool('hasCompletedOnboarding') ?? false;

    setState(() {
      _showOnboarding = !hasCompletedOnboarding;
      _isLoading = false;
    });
  }

  void _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasCompletedOnboarding', true);
    setState(() {
      _showOnboarding = false;
    });
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return MaterialApp(
      title: 'DentiPharm: Farmacologia',
      theme: appTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode,
      home: _showOnboarding
          ? OnboardingPage(onComplete: _completeOnboarding)
          : MainScreen(onToggleTheme: _toggleTheme, themeMode: _themeMode),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- Tela Principal com Navegação ---

class MainScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const MainScreen({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;
  final FavoritesService _favoritesService = FavoritesService();
  final HistoryService _historyService = HistoryService();

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeContentPage(
        favoritesService: _favoritesService,
        historyService: _historyService,
      ),
      const ProtocolListPage(useScaffold: false),
      FavoritesPage(
        favoritesService: _favoritesService,
        historyService: _historyService,
        onFavoritesChanged: () {},
        useScaffold: false,
      ),
      const NegatoscopePage(),
      const BibliographyPage(useScaffold: false),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DentiPharm',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Protocolos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb_outline),
            label: 'Negatoscópio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: 'Referências',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}


// --- Conteúdo da Tela Inicial ---
class HomeContentPage extends StatefulWidget {
  final FavoritesService favoritesService;
  final HistoryService historyService;

  const HomeContentPage({
    super.key,
    required this.favoritesService,
    required this.historyService,
  });

  @override
  State<HomeContentPage> createState() => _HomeContentPageState();
}

class _HomeContentPageState extends State<HomeContentPage> {
  String _searchText = '';
  Timer? _debounce;
  final Map<String, Color> _categoryColorCache = {};
  List<String> _favorites = [];
  List<Map<String, dynamic>> _history = [];
  List<Map<String, dynamic>> _searchSuggestions = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _loadHistory();
    // Pre-cache category colors
    for (var category in categories) {
      _categoryColorCache[category.title] = category.color;
      if (category.hasSubcategories) {
        for (var sub in category.subcategories!) {
          _categoryColorCache[sub.title] = sub.color;
        }
      }
    }
  }

  Future<void> _loadFavorites() async {
    final favorites = await widget.favoritesService.getFavorites();
    if (mounted) {
      setState(() {
        _favorites = favorites;
      });
    }
  }

  Future<void> _loadHistory() async {
    final history = await widget.historyService.getHistory();
    if (mounted) {
      setState(() {
        _history = history;
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    if (value.isNotEmpty) {
      _updateSearchSuggestions(value);
    } else {
      setState(() {
        _searchSuggestions = [];
      });
    }

    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _searchText = value.trim();
        });
      }
    });
  }

  void _updateSearchSuggestions(String query) {
    if (query.length < 2) {
      setState(() {
        _searchSuggestions = [];
      });
      return;
    }

    final lowerQuery = query.toLowerCase();
    final suggestions = <Map<String, dynamic>>[];
    final seen = <String>{};

    int calculateRelevance(String text, String query) {
      text = text.toLowerCase();
      if (text == query) return 100;
      if (text.startsWith(query)) return 90;
      if (text.contains(' $query')) return 80;
      if (text.contains(query)) return 70;
      return 0;
    }

    for (var entry in medicineData.entries) {
      final categoryTitle = entry.key;
      final categoryColor = _getCategoryColor(categoryTitle);

      for (var medicine in entry.value) {
        if (seen.contains(medicine.name)) continue;

        final nameRelevance = calculateRelevance(medicine.name, lowerQuery);
        final commercialNameRelevance = medicine.commercialNames
            .map((name) => calculateRelevance(name, lowerQuery))
            .fold(0, (max, current) => current > max ? current : max);
        final categoryRelevance = calculateRelevance(categoryTitle, lowerQuery);
        final indicationRelevance = calculateRelevance(medicine.indication, lowerQuery);

        final maxRelevance = [nameRelevance, commercialNameRelevance, categoryRelevance, indicationRelevance]
            .reduce((a, b) => a > b ? a : b);

        if (maxRelevance > 0) {
          seen.add(medicine.name);

          String matchType = 'medicine';
          if (commercialNameRelevance > nameRelevance) {
            matchType = 'commercial';
          } else if (categoryRelevance > nameRelevance) {
            matchType = 'category';
          } else if (indicationRelevance > nameRelevance) {
            matchType = 'indication';
          }

          suggestions.add({
            'name': medicine.name,
            'category': categoryTitle,
            'categoryColor': categoryColor,
            'matchType': matchType,
            'relevance': maxRelevance,
          });
        }
      }
    }

    suggestions.sort((a, b) => (b['relevance'] as int).compareTo(a['relevance'] as int));

    setState(() {
      _searchSuggestions = suggestions.take(6).toList();
    });
  }

  Color _getCategoryColor(String categoryTitle) {
    if (_categoryColorCache.containsKey(categoryTitle)) {
      return _categoryColorCache[categoryTitle]!;
    }
    // Fallback if not found (should not happen with pre-caching)
    for (var cat in categories) {
      if (cat.title == categoryTitle) return cat.color;
      if (cat.hasSubcategories) {
        for (var sub in cat.subcategories!) {
          if (sub.title == categoryTitle) return sub.color;
        }
      }
    }
    return Colors.grey;
  }

  List<Map<String, dynamic>> _filterMedicines(String query) {
    if (query.isEmpty) return [];

    final lowerCaseQuery = query.toLowerCase();
    final results = <Map<String, dynamic>>[];

    medicineData.forEach((category, medicines) {
      for (var medicine in medicines) {
        if (medicine.name.toLowerCase().contains(lowerCaseQuery) ||
            medicine.commercialNames.any((cn) => cn.toLowerCase().contains(lowerCaseQuery)) ||
            medicine.indication.toLowerCase().contains(lowerCaseQuery)) {
          results.add({
            'medicine': medicine,
            'categoryColor': _getCategoryColor(category),
            'categoryTitle': category,
          });
        }
      }
    });
    return results;
  }

  void _navigateToCategory(MedicineCategory category) {
    if (category.isProtocolCategory) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const ProtocolListPage(),
        ),
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CategoryPage(
            category: category,
            favoritesService: widget.favoritesService,
            historyService: widget.historyService,
            onFavoritesChanged: _loadFavorites,
          ),
        ),
      );
    }
  }

  Future<void> _navigateToDetail(Medicine medicine, Color color, String categoryTitle) async {
    await widget.historyService.addToHistory(medicine, categoryTitle, color);
    await _loadHistory();

    if (!mounted) return;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MedicineDetailPage(
          medicine: medicine,
          categoryColor: color,
          favoritesService: widget.favoritesService,
          onFavoriteChanged: _loadFavorites,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredMedicines = _filterMedicines(_searchText);
    final isSearching = _searchText.isNotEmpty;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Search Bar
          TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Buscar por princípio ativo ou nome comercial',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: _searchText.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchText = '';
                    _searchSuggestions = [];
                  });
                },
              )
                  : null,
            ),
          ),
          if (_searchSuggestions.isNotEmpty && !isSearching)
          // Suggestions Box
            Container(
              // ... UI for suggestions
            ),

          const SizedBox(height: 16),

          // Dynamic Content Area
          if (isSearching)
            _buildSearchResults(filteredMedicines)
          else ...[
            if (_history.isNotEmpty) _buildHistorySection(),
            _buildCategoryList(),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchResults(List<Map<String, dynamic>> results) {
    if (results.isEmpty) {
      return const Center(child: Text('Nenhum resultado encontrado.'));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Resultados da Busca', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...results.map((item) {
          final medicine = item['medicine'] as Medicine;
          final categoryColor = item['categoryColor'] as Color;
          final categoryTitle = item['categoryTitle'] as String;
          final isFavorite = _favorites.contains(medicine.name);
          return MedicineCard(
            medicine: medicine,
            categoryColor: categoryColor,
            isFavorite: isFavorite,
            onTap: () => _navigateToDetail(medicine, categoryColor, categoryTitle),
            onFavoriteTap: () async {
              if (isFavorite) {
                await widget.favoritesService.removeFavorite(medicine.name);
              } else {
                await widget.favoritesService.addFavorite(medicine.name);
              }
              _loadFavorites();
            },
          );
        })
      ],
    );
  }

  Widget _buildHistorySection() {
    final recentHistory = _history.take(5).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Recentes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(
                onPressed: () async {
                  await widget.historyService.clearHistory();
                  _loadHistory();
                },
                child: const Text('Limpar'))
          ],
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: recentHistory.length,
            itemBuilder: (context, index) {
              final item = recentHistory[index];
              final medicineName = item['name'] as String;
              final categoryTitle = item['categoryTitle'] as String;
              final colorValue = item['categoryColor'] as int;
              final categoryColor = Color(colorValue);

              final medicine = medicineData.values
                  .expand((list) => list)
                  .firstWhere((m) => m.name == medicineName, orElse: () => medicineData.values.first.first);

              return Container(
                width: 200,
                margin: const EdgeInsets.only(right: 12),
                child: Card(
                  child: InkWell(
                    onTap: () => _navigateToDetail(medicine, categoryColor, categoryTitle),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(medicineName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(categoryTitle, style: TextStyle(color: categoryColor, fontSize: 12)),
                          const Spacer(),
                          Text(medicine.indication,
                              maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildCategoryList() {
    final displayCategories = categories.where((c) => !c.isProtocolCategory).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Categorias', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...displayCategories.map((category) => CategoryCard(
          category: category,
          onTap: () => _navigateToCategory(category),
        )),
      ],
    );
  }
}

// --- Tela de Categoria ---
class CategoryPage extends StatefulWidget {
  final MedicineCategory category;
  final FavoritesService favoritesService;
  final HistoryService historyService;
  final VoidCallback onFavoritesChanged;

  const CategoryPage({
    super.key,
    required this.category,
    required this.favoritesService,
    required this.historyService,
    required this.onFavoritesChanged,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late Future<List<String>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _favoritesFuture = widget.favoritesService.getFavorites();
  }

  void _refreshFavorites() {
    setState(() {
      _favoritesFuture = widget.favoritesService.getFavorites();
    });
    widget.onFavoritesChanged();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.category.hasSubcategories
        ? widget.category.subcategories!
        : medicineData[widget.category.title] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
        backgroundColor: widget.category.color,
      ),
      body: FutureBuilder<List<String>>(
        future: _favoritesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final favorites = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: items.length,
            itemBuilder: (context, index) {
              if (items[index] is MedicineCategory) {
                final subCategory = items[index] as MedicineCategory;
                return CategoryCard(
                    category: subCategory,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => CategoryPage(
                            category: subCategory,
                            favoritesService: widget.favoritesService,
                            historyService: widget.historyService,
                            onFavoritesChanged: widget.onFavoritesChanged,
                          ),
                        ),
                      );
                    });
              } else if (items[index] is Medicine) {
                final medicine = items[index] as Medicine;
                final isFavorite = favorites.contains(medicine.name);
                return MedicineCard(
                  medicine: medicine,
                  categoryColor: widget.category.color,
                  isFavorite: isFavorite,
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    await widget.historyService.addToHistory(medicine, widget.category.title, widget.category.color);
                    if (!mounted) return;
                    await navigator.push(
                      MaterialPageRoute(
                        builder: (context) => MedicineDetailPage(
                          medicine: medicine,
                          categoryColor: widget.category.color,
                          favoritesService: widget.favoritesService,
                          onFavoriteChanged: _refreshFavorites,
                        ),
                      ),
                    );
                  },
                  onFavoriteTap: () async {
                    if (isFavorite) {
                      await widget.favoritesService.removeFavorite(medicine.name);
                    } else {
                      await widget.favoritesService.addFavorite(medicine.name);
                    }
                    _refreshFavorites();
                  },
                );
              }
              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}

// --- Tela de Detalhes do Medicamento ---
class MedicineDetailPage extends StatefulWidget {
  final Medicine medicine;
  final Color categoryColor;
  final FavoritesService favoritesService;
  final VoidCallback onFavoriteChanged;

  const MedicineDetailPage({
    super.key,
    required this.medicine,
    required this.categoryColor,
    required this.favoritesService,
    required this.onFavoriteChanged,
  });

  @override
  State<MedicineDetailPage> createState() => _MedicineDetailPageState();
}

class _MedicineDetailPageState extends State<MedicineDetailPage> {
  late Future<bool> _isFavoriteFuture;

  @override
  void initState() {
    super.initState();
    _isFavoriteFuture = widget.favoritesService.isFavorite(widget.medicine.name);
  }

  void _toggleFavorite() async {
    final isFavorite = await _isFavoriteFuture;

    if (isFavorite) {
      await widget.favoritesService.removeFavorite(widget.medicine.name);
    } else {
      await widget.favoritesService.addFavorite(widget.medicine.name);
    }

    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);

    if (isFavorite) {
      messenger.showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.star_border, color: Colors.white),
              SizedBox(width: 8),
              Text('Removido dos favoritos'),
            ],
          ),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.grey,
        ),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.star, color: Colors.amber),
              SizedBox(width: 8),
              Text('Adicionado aos favoritos'),
            ],
          ),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
        ),
      );
    }

    setState(() {
      _isFavoriteFuture =
          widget.favoritesService.isFavorite(widget.medicine.name);
    });
    widget.onFavoriteChanged();
  }

  Widget _buildDetailTile(BuildContext context, String title, String content, IconData icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Do not build the tile if content is empty
    if (content.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        leading: Icon(icon, color: widget.categoryColor),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: widget.categoryColor),
        ),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
            child: Text(
              content,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15,
                color: isDark ? Colors.grey[300] : Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Seção "Saiba Mais": mecanismo de ação e farmacodinâmica detalhados.
  Widget _buildSaibaMaisSection(BuildContext context) {
    final info = pharmacologyData[widget.medicine.name];
    if (info == null) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : Colors.grey[800];

    Widget subsection(String title, String content, IconData icon) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: widget.categoryColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: widget.categoryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              content,
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 15, height: 1.4, color: textColor),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: widget.categoryColor.withValues(alpha: 0.6), width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        leading: Icon(Icons.school_rounded, color: widget.categoryColor),
        title: Text(
          'Saiba Mais',
          style: TextStyle(fontWeight: FontWeight.bold, color: widget.categoryColor),
        ),
        subtitle: const Text('Mecanismo de ação e farmacodinâmica'),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                subsection('Classe Farmacológica', info.drugClass, Icons.category_rounded),
                subsection('Mecanismo de Ação', info.mechanism, Icons.biotech_rounded),
                subsection('Farmacodinâmica', info.pharmacodynamics, Icons.insights_rounded),
                subsection('Relevância na Odontologia', info.clinicalNotes, Icons.medical_services_rounded),
                Text(
                  'Conteúdo de caráter educativo. Não substitui a avaliação clínica individualizada nem as bulas e diretrizes oficiais.',
                  style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey[500]),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Cartão expansível com o mesmo visual da seção "Saiba Mais".
  Widget _buildHighlightCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: widget.categoryColor.withValues(alpha: 0.6), width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        leading: Icon(icon, color: widget.categoryColor),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: widget.categoryColor),
        ),
        subtitle: Text(subtitle),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberBadge(int number) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: widget.categoryColor.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: Text(
        '$number',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: widget.categoryColor,
        ),
      ),
    );
  }

  /// Seção "Pesquisas Relacionadas": resumo curto de cada estudo publicado.
  Widget _buildResearchSection(BuildContext context) {
    final studies = researchData[widget.medicine.name];
    if (studies == null || studies.isEmpty) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : Colors.grey[800];

    return _buildHighlightCard(
      icon: Icons.science_rounded,
      title: 'Pesquisas Relacionadas',
      subtitle: 'Resumo de estudos científicos publicados',
      children: [
        for (var i = 0; i < studies.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _numberBadge(i + 1),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    studies[i].summary,
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 15, height: 1.4, color: textColor),
                  ),
                ),
              ],
            ),
          ),
        Text(
          'Os números correspondem às citações completas na seção Referências.',
          style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey[500]),
        ),
      ],
    );
  }

  /// Seção "Referências": citação completa (Vancouver) de cada estudo.
  Widget _buildReferencesSection(BuildContext context) {
    final studies = researchData[widget.medicine.name];
    if (studies == null || studies.isEmpty) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : Colors.grey[800];

    return _buildHighlightCard(
      icon: Icons.library_books_rounded,
      title: 'Referências',
      subtitle: 'Fontes das pesquisas relacionadas',
      children: [
        for (var i = 0; i < studies.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _numberBadge(i + 1),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        studies[i].reference,
                        style: TextStyle(fontSize: 14, height: 1.4, color: textColor),
                      ),
                      if (studies[i].url.isNotEmpty)
                        Row(
                          children: [
                            Expanded(
                              child: SelectableText(
                                studies[i].url,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: widget.categoryColor,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              tooltip: 'Copiar link',
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: studies[i].url));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Link copiado'),
                                    duration: Duration(seconds: 2),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.medicine.name),
        backgroundColor: widget.categoryColor,
        actions: [
          FutureBuilder<bool>(
            future: _isFavoriteFuture,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final isFavorite = snapshot.data!;
                return IconButton(
                  icon: Icon(
                    isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
                    color: isFavorite ? Colors.amber : Colors.white,
                    size: 28,
                  ),
                  onPressed: _toggleFavorite,
                  tooltip: isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
                );
              }
              return IconButton(
                icon: const Icon(Icons.star_border_rounded, color: Colors.white, size: 28),
                onPressed: null,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              widget.medicine.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: widget.categoryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${widget.medicine.indication.split('.').first}.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
            const Divider(height: 30),
            _buildDetailTile(
              context,
              'Nomes Comerciais',
              widget.medicine.commercialNames.join(', '),
              Icons.business_center_rounded,
            ),
            _buildDetailTile(
              context,
              'Indicação na Odontologia',
              widget.medicine.indication,
              Icons.check_circle_outline,
            ),
            _buildDetailTile(
              context,
              'Posologia Padrão',
              widget.medicine.posology,
              Icons.schedule,
            ),
            _buildDetailTile(
              context,
              'Contraindicações Principais',
              widget.medicine.contraindication,
              Icons.do_not_disturb_on_total_silence_rounded,
            ),
            _buildDetailTile(
              context,
              'Reações Adversas Comuns',
              widget.medicine.adverseReactions,
              Icons.warning_amber_rounded,
            ),
            _buildDetailTile(
              context,
              'Interações Medicamentosas',
              widget.medicine.interactions,
              Icons.swap_horiz,
            ),
            _buildSaibaMaisSection(context),
            _buildResearchSection(context),
            _buildReferencesSection(context),
          ],
        ),
      ),
    );
  }
}

class FavoritesPage extends StatefulWidget {
  final FavoritesService favoritesService;
  final HistoryService historyService;
  final VoidCallback onFavoritesChanged;
  final bool useScaffold;

  const FavoritesPage({
    super.key,
    required this.favoritesService,
    required this.historyService,
    required this.onFavoritesChanged,
    this.useScaffold = true,
  });

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late Future<List<Medicine>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _favoritesFuture = _getFavoriteMedicines();
  }

  Future<List<Medicine>> _getFavoriteMedicines() async {
    final favoriteNames = await widget.favoritesService.getFavorites();
    final allMedicines = medicineData.values.expand((list) => list).toList();
    return allMedicines.where((med) => favoriteNames.contains(med.name)).toList();
  }

  void _refreshFavorites() {
    setState(() {
      _favoritesFuture = _getFavoriteMedicines();
    });
    widget.onFavoritesChanged();
  }

  @override
  Widget build(BuildContext context) {
    final content = FutureBuilder<List<Medicine>>(
      future: _favoritesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Nenhum medicamento favoritado.'));
        }
        final favorites = snapshot.data!;
        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final medicine = favorites[index];
            // Find category color - this is inefficient but works for now
            String categoryTitle = '';
            Color categoryColor = Colors.grey;
            medicineData.forEach((key, value) {
              if (value.contains(medicine)) {
                categoryTitle = key;
                // This part might be inefficient if categories is large
                final category = categories.firstWhere(
                      (c) => c.title == key,
                  orElse: () => categories.firstWhere(
                        (c) => c.subcategories?.any((s) => s.title == key) ?? false,
                  ),
                );
                categoryColor = category.color;
              }
            });

            return MedicineCard(
              medicine: medicine,
              categoryColor: categoryColor,
              isFavorite: true,
              onTap: () async {
                final navigator = Navigator.of(context);
                await widget.historyService.addToHistory(medicine, categoryTitle, categoryColor);
                if (!mounted) return;
                await navigator.push(MaterialPageRoute(
                    builder: (context) => MedicineDetailPage(
                      medicine: medicine,
                      categoryColor: categoryColor,
                      favoritesService: widget.favoritesService,
                      onFavoriteChanged: _refreshFavorites,
                    )));
              },
              onFavoriteTap: () async {
                await widget.favoritesService.removeFavorite(medicine.name);
                _refreshFavorites();
              },
            );
          },
        );
      },
    );

    if (!widget.useScaffold) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: content,
    );
  }
}

// --- Telas de Protocolos ---
class ProtocolListPage extends StatelessWidget {
  final bool useScaffold;
  const ProtocolListPage({super.key, this.useScaffold = true});

  @override
  Widget build(BuildContext context) {
    final content = ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: protocolData.length,
      itemBuilder: (context, index) {
        final protocol = protocolData[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Icon(protocol.icon, color: const Color(0xFF607D8B), size: 32),
            title: Text(protocol.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(protocol.description),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ProtocolDetailPage(protocol: protocol),
                ),
              );
            },
          ),
        );
      },
    );

    if (!useScaffold) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Protocolos Farmacológicos'),
        backgroundColor: const Color(0xFF607D8B),
      ),
      body: content,
    );
  }
}

class ProtocolDetailPage extends StatelessWidget {
  final ClinicalProtocol protocol;

  const ProtocolDetailPage({super.key, required this.protocol});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(protocol.title),
        backgroundColor: const Color(0xFF607D8B),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTile(
              context,
              'Passos Clínicos',
              Icons.format_list_numbered_rounded,
              protocol.steps.entries.map((e) => DetailRow(title: e.key, content: e.value)).toList(),
            ),
            if (protocol.prescriptions.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildSectionTile(
                context,
                'Sugestões de Prescrição',
                Icons.medication_rounded,
                protocol.prescriptions.map((e) => DetailRow(content: e)).toList(),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTile(BuildContext context, String title, IconData icon, List<Widget> children) {
    return Card(
      elevation: 2,
      child: ExpansionTile(
        leading: Icon(icon, color: const Color(0xFF607D8B)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF607D8B))),
        initiallyExpanded: true,
        children: children,
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String? title;
  final String content;
  const DetailRow({super.key, this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(
              title!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          if (title != null) const SizedBox(height: 4),
          Text(
            content,
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4),
          ),
        ],
      ),
    );
  }
}

class MedicineCard extends StatelessWidget {
  final Medicine medicine;
  final Color categoryColor;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const MedicineCard({
    super.key,
    required this.medicine,
    required this.categoryColor,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: Icon(
          Icons.medical_services_rounded,
          color: categoryColor,
        ),
        title: Text(medicine.name),
        subtitle: Text(
          'Indicação: ${medicine.indication.split('.').first}.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontStyle: FontStyle.italic),
        ),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.star : Icons.star_border,
            color: isFavorite ? Colors.amber : Colors.grey,
          ),
          onPressed: onFavoriteTap,
        ),
        onTap: onTap,
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final MedicineCategory category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(category.icon, color: category.color, size: 32),
        title: Text(category.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(category.description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
