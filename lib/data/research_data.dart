// DentiPharm - Conteúdo das seções "Pesquisas Relacionadas" e "Referências"
//
// Cada medicamento (indexado pelo nome exatamente como em `medicineData`,
// lib/main.dart) possui estudos científicos reais e publicados, verificados
// na base PubMed/Cochrane. O resumo curto aparece na seção "Pesquisas
// Relacionadas" e a referência bibliográfica completa (estilo Vancouver),
// com a mesma numeração, na seção "Referências".

class ResearchStudy {
  /// Resumo curto do estudo (delineamento e achado principal).
  final String summary;

  /// Referência bibliográfica completa no estilo Vancouver (com DOI/PMID).
  final String reference;

  /// Link verificado para o artigo no PubMed ou DOI.
  final String url;

  const ResearchStudy({
    required this.summary,
    required this.reference,
    this.url = '',
  });
}

const Map<String, List<ResearchStudy>> researchData = {
  // ---------------------------------------------------------------------------
  // ANALGÉSICOS NÃO OPIOIDES / AINEs
  // ---------------------------------------------------------------------------
  'Ibuprofeno': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (72 ensaios, 9.186 adultos) mostrou que dose única oral de ibuprofeno 400 mg alivia em ao menos 50% a dor pós-operatória moderada a intensa em 54% dos pacientes (NNT 2,5), com destaque em cirurgia de terceiros molares e eventos adversos semelhantes ao placebo.',
      reference:
          'Derry C, Derry S, Moore RA, McQuay HJ. Single dose oral ibuprofen for acute postoperative pain in adults. Cochrane Database Syst Rev. 2009;(3):CD001548. doi: 10.1002/14651858.CD001548.pub2. PMID: 19588326.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/19588326/',
    ),
    ResearchStudy(
      summary:
          'Metanálise Cochrane (3 ensaios, 1.647 pacientes, majoritariamente cirurgia odontológica) demonstrou que a associação ibuprofeno 400 mg + paracetamol 1.000 mg proporciona analgesia superior aos fármacos isolados (NNT 1,5 vs. placebo) e prolonga o tempo até medicação de resgate.',
      reference:
          'Derry CJ, Derry S, Moore RA. Single dose oral ibuprofen plus paracetamol (acetaminophen) for acute postoperative pain. Cochrane Database Syst Rev. 2013;2013(6):CD010210. doi: 10.1002/14651858.CD010210.pub2. PMID: 23794268.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/23794268/',
    ),
  ],
  'Paracetamol': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (21 ensaios, 1.968 pacientes) avaliou o paracetamol após exodontia de terceiros molares inferiores e confirmou alívio significativo da dor em 4 e 6 horas (melhor resposta com 1.000 mg) sem aumento significativo de eventos adversos frente ao placebo.',
      reference:
          'Weil K, Hooper L, Afzal Z, Esposito M, Worthington HV, van Wijk AJ, et al. Paracetamol for pain relief after surgical removal of lower wisdom teeth. Cochrane Database Syst Rev. 2007;2007(3):CD004487. doi: 10.1002/14651858.CD004487.pub2. PMID: 17636762.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/17636762/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (51 ensaios, 5.762 adultos) demonstrou que dose única oral de paracetamol (500 a 1.000 mg) promove analgesia eficaz por cerca de 4 horas em aproximadamente metade dos pacientes com dor pós-operatória aguda (NNT 3,6 para 1.000 mg).',
      reference:
          'Toms L, McQuay HJ, Derry S, Moore RA. Single dose oral paracetamol (acetaminophen) for postoperative pain in adults. Cochrane Database Syst Rev. 2008;2008(4):CD004602. doi: 10.1002/14651858.CD004602.pub2. PMID: 18843665.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/18843665/',
    ),
  ],
  'Dipirona': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (8 ensaios, 809 adultos) indicou que dose única oral de dipirona 500 mg alcançou alívio de ao menos 50% da dor pós-operatória moderada a intensa em mais de 70% dos participantes (NNT 2,4 vs. placebo), reduzindo a necessidade de analgesia de resgate.',
      reference:
          'Hearn L, Derry S, Moore RA. Single dose dipyrone (metamizole) for acute postoperative pain in adults. Cochrane Database Syst Rev. 2016;4(4):CD011421. doi: 10.1002/14651858.CD011421.pub2. PMID: 27096578.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/27096578/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico multicêntrico, randomizado e duplo-cego com 253 pacientes submetidos à exodontia de terceiros molares inferiores mostrou que dipirona oral 1 g teve eficácia analgésica equivalente ao ibuprofeno 600 mg, enquanto 2 g superou o ibuprofeno na primeira hora.',
      reference:
          'Planas ME, Gay-Escoda C, Bagán JV, Santamaría J, Peñarrocha M, Donado M, et al. Oral metamizol (1 g and 2 g) versus ibuprofen and placebo in the treatment of lower third molar surgery pain: randomised double-blind multi-centre study. Eur J Clin Pharmacol. 1998;53(6):405-9. doi: 10.1007/s002280050400. PMID: 9580448.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9580448/',
    ),
  ],
  'Naproxeno': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (15 ensaios, 1.509 adultos) demonstrou que dose única oral de naproxeno/naproxeno sódico 500/550 mg produz analgesia eficaz na dor pós-operatória aguda (NNT 2,7) com duração mediana de 8,9 horas até a necessidade de resgate.',
      reference:
          'Derry C, Derry S, Moore RA, McQuay HJ. Single dose oral naproxen and naproxen sodium for acute postoperative pain in adults. Cochrane Database Syst Rev. 2009;2009(1):CD004234. doi: 10.1002/14651858.CD004234.pub3. PMID: 19160232.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/19160232/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego, em cirurgia de terceiros molares inclusos (42 pacientes) verificou que o naproxeno sódico pré-operatório controlou a dor e o trismo de modo semelhante ao diclofenaco potássico e ao etodolaco.',
      reference:
          'Akbulut N, Üstüner E, Atakan C, Çölok G. Comparison of the effect of naproxen, etodolac and diclofenac on postoperative sequels following third molar surgery: a randomised, double-blind, crossover study. Med Oral Patol Oral Cir Bucal. 2014;19(2):e149-56. doi: 10.4317/medoral.19518. PMID: 24316711.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24316711/',
    ),
  ],
  'Cetoprofeno': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (24 ensaios) mostrou que o cetoprofeno oral (25 a 100 mg) é altamente eficaz na dor pós-operatória aguda (NNT 2,9 para 50 mg no geral), apresentando desempenho ainda superior nos estudos de cirurgia odontológica (NNT 1,8).',
      reference:
          'Gaskell H, Derry S, Wiffen PJ, Moore RA. Single dose oral ketoprofen or dexketoprofen for acute postoperative pain in adults. Cochrane Database Syst Rev. 2017;5(5):CD007355. doi: 10.1002/14651858.CD007355.pub3. PMID: 28540716.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28540716/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego com 96 pacientes submetidos à exodontia de terceiros molares inferiores constatou que o cetoprofeno reduziu significativamente o uso de analgésico de resgate, com melhor controle álgico quando administrado 60 minutos após a cirurgia.',
      reference:
          'Kaczmarzyk T, Wichlinski J, Stypulkowska J, Zaleska M, Woron J. Preemptive effect of ketoprofen on postoperative pain following third molar surgery. A prospective, randomized, double-blinded clinical trial. Int J Oral Maxillofac Surg. 2010;39(7):647-52. doi: 10.1016/j.ijom.2010.02.019. PMID: 20338728.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/20338728/',
    ),
  ],
  'Ácido Acetilsalicílico (AAS)': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (68 ensaios) mostrou que o AAS em dose única de 600 a 1.000 mg promove analgesia comparável mg a mg ao paracetamol (NNT 4,2 para 600/650 mg), porém doses mais altas aumentam irritação gástrica e sonolência.',
      reference:
          'Derry S, Moore RA. Single dose oral aspirin for acute postoperative pain in adults. Cochrane Database Syst Rev. 2012;2012(4):CD002067. doi: 10.1002/14651858.CD002067.pub2. PMID: 22513905.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/22513905/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise (35 estudos) concluiu que pacientes em monoterapia antiplaquetária com AAS não apresentam aumento significativo de sangramento imediato ou tardio após exodontias simples, não se recomendando suspender o fármaco.',
      reference:
          'AlAgil J, AlDaamah Z, Khan A, Omar O. Risk of postoperative bleeding after dental extraction in patients on antiplatelet therapy: systematic review and meta-analysis. Oral Surg Oral Med Oral Pathol Oral Radiol. 2024;137(3):224-42. doi: 10.1016/j.oooo.2023.10.006. PMID: 38155005.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/38155005/',
    ),
  ],
  'Diclofenaco': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (18 ensaios, 3.714 adultos) demonstrou que o diclofenaco potássico 50 mg (liberação rápida) possui elevada eficácia analgésica pós-operatória (NNT 2,1), superando amplamente a formulação sódica entérica na dor aguda (NNT 6,6).',
      reference:
          'Derry S, Wiffen PJ, Moore RA. Single dose oral diclofenac for acute postoperative pain in adults. Cochrane Database Syst Rev. 2015;2015(7):CD004768. doi: 10.1002/14651858.CD004768.pub3. PMID: 26151766.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/26151766/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado de boca dividida em exodontia bilateral de terceiros molares (30 pacientes) comparou diclofenaco sódico e dexametasona por 3 dias, observando controle adequado da dor imediata em ambos, porém menor edema, trismo e resgate com dexametasona.',
      reference:
          'Lima CAA, Favarini VT, Torres AM, da Silva RA, Sato FRL. Oral dexamethasone decreases postoperative pain, swelling, and trismus more than diclofenac following third molar removal: a randomized controlled clinical trial. Oral Maxillofac Surg. 2017;21(3):321-6. doi: 10.1007/s10006-017-0635-0. PMID: 28597117.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28597117/',
    ),
  ],
  'Nimesulida': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e de boca dividida em cirurgia de terceiros molares demonstrou que nimesulida 100 mg (12/12h por 3 dias) e cetoprofeno 100 mg controlaram eficazmente dor, edema e trismo sem necessidade de medicação de resgate.',
      reference:
          'Pouchain EC, Costa FWG, Bezerra TP, Soares ECS. Comparative efficacy of nimesulide and ketoprofen on inflammatory events in third molar surgery: a split-mouth, prospective, randomized, double-blind study. Int J Oral Maxillofac Surg. 2015;44(7):876-84. doi: 10.1016/j.ijom.2014.10.026. PMID: 25847016.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/25847016/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado cruzado em exodontia de terceiros molares inferiores inclusos (20 pacientes) mostrou analgesia semelhante entre nimesulida e meloxicam, mas menor edema e melhor abertura bucal em 72 horas no grupo tratado com nimesulida.',
      reference:
          'De Menezes SAF, Cury PR. Efficacy of nimesulide versus meloxicam in the control of pain, swelling and trismus following extraction of impacted lower third molar. Int J Oral Maxillofac Surg. 2010;39(6):580-4. doi: 10.1016/j.ijom.2010.03.012. PMID: 20409689.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/20409689/',
    ),
  ],
  'Meloxicam': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e cruzado (50 pacientes) após exodontia de terceiros molares inferiores mostrou que meloxicam 7,5 mg/dia controla bem a dor em extrações sem osteotomia, enquanto 15 mg/dia é mais eficaz quando há osteotomia.',
      reference:
          'Calvo AM, Sakai VT, Giglio FPM, Modena KCS, Colombini BL, Benetello V, et al. Analgesic and anti-inflammatory dose-response relationship of 7.5 and 15 mg meloxicam after lower third molar removal: a double-blind, randomized, crossover study. Int J Oral Maxillofac Surg. 2007;36(1):26-31. doi: 10.1016/j.ijom.2006.09.006. PMID: 17112703.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/17112703/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego com 36 pacientes submetidos à exodontia de terceiros molares mandibulares observou menor dor pós-operatória e menor trismo com dose única pré-operatória de meloxicam 15 mg em comparação ao diclofenaco 100 mg.',
      reference:
          'Orozco-Solís M, García-Ávalos Y, Pichardo-Ramírez C, Tobías-Azúa F, Zapata-Morales JR, Aragon-Martínez OH, et al. Single dose of diclofenac or meloxicam for control of pain, facial swelling, and trismus in oral surgery. Med Oral Patol Oral Cir Bucal. 2016;21(1):e127-34. doi: 10.4317/medoral.20925. PMID: 26615509.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/26615509/',
    ),
  ],
  'Piroxicam': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane de ensaios randomizados estimou NNT de 2,7 para dose única oral de piroxicam 20 mg na dor pós-operatória moderada a intensa, embora com número reduzido de participantes avaliados na literatura.',
      reference:
          'Edwards JE, Loke YK, Moore RA, McQuay HJ. Single dose piroxicam for acute postoperative pain. Cochrane Database Syst Rev. 2000;2000(4):CD002762. doi: 10.1002/14651858.CD002762. PMID: 11034755.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/11034755/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado cruzado com 53 pacientes submetidos à exodontia bilateral de terceiros molares inferiores constatou que piroxicam 20 mg por via oral ou sublingual promoveu controle equivalente de dor, edema e trismo por 7 dias.',
      reference:
          'Trindade PAK, Giglio FPM, Colombini-Ishikiriama BL, Calvo AM, Modena KCS, Ribeiro DA, et al. Comparison of oral versus sublingual piroxicam during postoperative pain management after lower third molar extraction. Int J Oral Maxillofac Surg. 2011;40(3):292-7. doi: 10.1016/j.ijom.2010.10.026. PMID: 21144709.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21144709/',
    ),
  ],
  'Etoricoxib': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (6 ensaios, 1.214 adultos) evidenciou elevada eficácia analgésica da dose única oral de etoricoxib 120 mg (NNT 1,8 geral e NNT 1,6 em estudos odontológicos), com mediana de 20 horas até medicação de resgate.',
      reference:
          'Clarke R, Derry S, Moore RA. Single dose oral etoricoxib for acute postoperative pain in adults. Cochrane Database Syst Rev. 2014;2014(5):CD004309. doi: 10.1002/14651858.CD004309.pub4. PMID: 24809657.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24809657/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego com 588 pacientes após exodontia de terceiros molares impactados demonstrou que etoricoxib 90 ou 120 mg (1x/dia) controlou a dor nos dias 2 e 3 tão bem quanto ibuprofeno 600 mg (6/6h) e com menos náuseas que paracetamol/codeína.',
      reference:
          'Brown JD, Daniels SE, Bandy DP, Ko AT, Gammaitoni A, Mehta A, et al. Evaluation of multiday analgesia with etoricoxib in a double-blind, randomized controlled trial using the postoperative third-molar extraction dental pain model. Clin J Pain. 2013;29(6):492-8. doi: 10.1097/AJP.0b013e318260c144. PMID: 23247002.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/23247002/',
    ),
  ],
  'Celecoxib': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (10 ensaios, 1.785 adultos) mostrou que celecoxib 400 mg em dose única proporciona analgesia eficaz comparável ao ibuprofeno 400 mg (NNT 2,6 vs. 4,2 com 200 mg) e tempo mediano de 8,4 horas até medicação de resgate.',
      reference:
          'Derry S, Moore RA. Single dose oral celecoxib for acute postoperative pain in adults. Cochrane Database Syst Rev. 2013;2013(10):CD004233. doi: 10.1002/14651858.CD004233.pub4. PMID: 24150982.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24150982/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 98 pacientes submetidos à remoção cirúrgica de terceiros molares inferiores inclusos observou menores escores de dor em 6, 12 e 24 horas no grupo celecoxib frente ao ibuprofeno e ao placebo, sem diferença em edema e trismo.',
      reference:
          'Isola G, Matarese M, Ramaglia L, Cicciù M, Matarese G. Evaluation of the efficacy of celecoxib and ibuprofen on postoperative pain, swelling, and mouth opening after surgical removal of impacted third molars: a randomized, controlled clinical trial. Int J Oral Maxillofac Surg. 2019;48(10):1348-54. doi: 10.1016/j.ijom.2019.02.006. PMID: 30853212.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30853212/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // ANALGÉSICOS OPIOIDES
  // ---------------------------------------------------------------------------
  'Codeína': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (35 ensaios) mostrou que a codeína 60 mg isolada tem eficácia analgésica baixa na dor pós-operatória (NNT 12 geral e NNT 21 em cirurgia odontológica), justificando seu uso clínico apenas em combinação com analgésicos não opioides.',
      reference:
          'Derry S, Moore RA, McQuay HJ. Single dose oral codeine, as a single agent, for acute postoperative pain in adults. Cochrane Database Syst Rev. 2010;(4):CD008099. doi: 10.1002/14651858.CD008099.pub2. PMID: 20393966.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/20393966/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (6 ensaios, 1.342 adultos) demonstrou que a associação de ibuprofeno 400 mg com codeína (25,6 a 60 mg) atinge alívio de ao menos 50% da dor em 64% dos pacientes (NNT 2,2), superando os componentes isolados.',
      reference:
          'Derry S, Karlin SM, Moore RA. Single dose oral ibuprofen plus codeine for acute postoperative pain in adults. Cochrane Database Syst Rev. 2015;2015(2):CD010107. doi: 10.1002/14651858.CD010107.pub3. PMID: 25927097.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/25927097/',
    ),
  ],
  'Tramadol': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios randomizados (172 pacientes) constatou que a aplicação submucosa adjacente ao terceiro molar inferior impactado controla a dor nas primeiras 6 horas e reduz o consumo total de analgésicos de resgate.',
      reference:
          'Gonçalves KK, Santos MS, Barbirato DD, Silva CC, Barros AV, Araújo ES, et al. Is the injection of tramadol effective at control of pain after impacted mandibular third molar extractions? A systematic review and meta-analysis. Med Oral Patol Oral Cir Bucal. 2022;27(6):e560-8. doi: 10.4317/medoral.25498. PMID: 35975800.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/35975800/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego em cirurgia de terceiros molares mandibulares mostrou menor intensidade de dor inflamatória e menor uso de resgate com meloxicam 15 mg pré-operatório do que com tramadol 50 mg isolado, reforçando o papel primário dos AINEs na dor odontológica.',
      reference:
          'Isiordia-Espinoza MA, Sánchez-Prieto M, Tobías-Azúa F, Reyes-García JG. Pre-emptive analgesic effectiveness of meloxicam versus tramadol after mandibular third molar surgery: a pilot study. J Oral Maxillofac Surg. 2012;70(1):31-6. doi: 10.1016/j.joms.2011.03.039. PMID: 21783298.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21783298/',
    ),
  ],
  'Morfina': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego (88 pacientes) em exodontia cirúrgica mostrou que a infiltração submucosa periférica de 2 mg de morfina reduziu os escores de dor pós-operatória apenas quando administrada em tecido inflamado, confirmando a ação opioide periférica dependente de inflamação.',
      reference:
          'Akural E, Järvimäki V, Alaniska K, Oikarinen K, Alahuhta S. Peripheral morphine reduces acute pain in inflamed tissue after third molar extraction: A double-blind, randomized, active-controlled clinical trial. Scand J Pain. 2016;11:59-64. doi: 10.1016/j.sjpain.2015.11.013. PMID: 28850471.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28850471/',
    ),
    ResearchStudy(
      summary:
          'Revisão clínica sobre titulação intravenosa pós-operatória de morfina mostrou alívio eficaz em mais de 90% dos pacientes hospitalizados com dor aguda intensa e baixa incidência de depressão ventilatória quando respeitados limites estritos de titulação e sedação.',
      reference:
          'Aubrun F, Mazoit JX, Riou B. Postoperative intravenous morphine titration. Br J Anaesth. 2012;108(2):193-201. doi: 10.1093/bja/aer458. PMID: 22250276.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/22250276/',
    ),
  ],
  'Metadona': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (181 adultos em 3 estudos) sobre dor crônica não oncológica encontrou evidência limitada de eficácia analgésica da metadona frente ao placebo e destacou a necessidade de monitoramento rigoroso pelo perfil farmacocinético complexo.',
      reference:
          'Haroutiunian S, McNicol ED, Lipman AG. Methadone for chronic non-cancer pain in adults. Cochrane Database Syst Rev. 2012;11(11):CD008025. doi: 10.1002/14651858.CD008025.pub2. PMID: 23152251.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/23152251/',
    ),
    ResearchStudy(
      summary:
          'Revisão odontológica sobre pacientes em terapia de manutenção com metadona descreveu elevada prevalência de xerostomia, cárie rampante (agravada por soluções xaroposas açucaradas) e doença periodontal, exigindo protocolo preventivo intensivo.',
      reference:
          'Brondani M, Park PE. Methadone and oral health--a brief review. J Dent Hyg. 2011;85(2):92-8. PMID: 21619737.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21619737/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // CONTROLE DO MEDO E DA ANSIEDADE
  // ---------------------------------------------------------------------------
  'Óxido Nitroso': [
    ResearchStudy(
      summary:
          'Revisão sistemática com metanálise sobre sedação inalatória com óxido nitroso em procedimentos odontológicos cirúrgicos mostrou taxas de conclusão do procedimento e satisfação do paciente equivalentes às de outros sedativos, com rápida recuperação.',
      reference:
          'Piccialli F, Fiore M, Giurazza R, Falso F, Simeon V, Chiodini P, et al. Efficacy and Safety of Nitrous Oxide (N2O) Inhalation Sedation Compared to Other Sedative Agents in Dental Procedures: A Systematic Review with Meta-Analysis. Medicina (Kaunas). 2025;61(5):929. doi: 10.3390/medicina61050929. PMID: 40428887.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/40428887/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise em odontopediatria (crianças de 3 a 16 anos) não encontrou diferença estatística significativa de eficácia comportamental entre a sedação consciente com óxido nitroso e o midazolam, confirmando ambos como opções eficazes.',
      reference:
          'Khole M, Chavhan P, Sajjanar A, Shah S, Salvi P. Comparative evaluation of efficacy and safety of nitrous oxide and midazolam for conscious sedation in pediatric dental patients: a systematic review and meta-analysis. J Dent Anesth Pain Med. 2025;25(3):161-82. doi: 10.17245/jdapm.2025.25.3.161. PMID: 40521429.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/40521429/',
    ),
  ],
  'Diazepam': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado brasileiro com 120 pacientes ansiosos submetidos à exodontia de terceiros molares demonstrou que diazepam, midazolam e óxido nitroso reduziram significativamente a ansiedade, mantendo estabilidade oximétrica e hemodinâmica.',
      reference:
          'de Moares MB, Barbier WS, Raldi FV, Nascimento RD, Dos Santos LM, Sato FRL. Comparison of Three Anxiety Management Protocols for Extraction of Third Molars With the Use of Midazolam, Diazepam, and Nitrous Oxide: A Randomized Clinical Trial. J Oral Maxillofac Surg. 2019;77(11):2258.e1-2258.e8. doi: 10.1016/j.joms.2019.06.001. PMID: 31319053.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/31319053/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico prospectivo, randomizado e duplo-cego com 100 pacientes em cirurgia de terceiros molares inclusos verificou sedação eficaz e segura com diazepam oral, com recuperação pós-operatória mais rápida que a do lorazepam.',
      reference:
          'Sharma V, Singh A, Sharma P, Kaur S, Zutshi A. Comparative Study Between Oral Lorazepam and Diazepam as Sedation in Oral and Maxillofacial Surgery. J Maxillofac Oral Surg. 2019;18(2):256-9. doi: 10.1007/s12663-018-1096-1. PMID: 30996548.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30996548/',
    ),
  ],
  'Midazolam': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (50 ensaios, 3.704 crianças) concluiu que o midazolam oral (0,25 a 1 mg/kg) é o agente com melhor evidência de eficácia para melhorar a cooperação comportamental durante o atendimento odontopediátrico frente ao placebo.',
      reference:
          'Ashley PF, Chaudhary M, Lourenço-Matharu L. Sedation of children undergoing dental treatment. Cochrane Database Syst Rev. 2018;12(12):CD003877. doi: 10.1002/14651858.CD003877.pub5. PMID: 30566228.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30566228/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e cruzado em cirurgia ambulatorial de terceiros molares inclusos mostrou que a sedação intravenosa com midazolam produziu nível satisfatório de sedação e amnésia anterógrada marcante, sem intercorrências respiratórias.',
      reference:
          'Ustün Y, Gündüz M, Erdoğan O, Benlidayi ME. Dexmedetomidine versus midazolam in outpatient third molar surgery. J Oral Maxillofac Surg. 2006;64(9):1353-8. doi: 10.1016/j.joms.2006.05.020. PMID: 16916668.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/16916668/',
    ),
  ],
  'Triazolam': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e controlado por placebo com 79 pacientes ansiosos submetidos a tratamento endodôntico demonstrou que triazolam 0,25 mg oral produziu ansiólise, amnésia e recuperação mais rápida que diazepam 5 mg.',
      reference:
          'Ehrich DG, Lundgren JP, Dionne RA, Nicoll BK, Hutter JW. Comparison of triazolam, diazepam, and placebo as outpatient oral premedication for endodontic patients. J Endod. 1997;23(3):181-4. doi: 10.1016/S0099-2399(97)80272-5. PMID: 9594761.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9594761/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico duplo-cego controlado por placebo em pacientes com elevada ansiedade odontológica confirmou que o triazolam oral administrado 1 hora antes reduziu cognições ansiosas e movimentos disruptivos durante anestesia local e preparo cavitário.',
      reference:
          'Milgrom P, Quarnstrom FC, Longley A, Libed E. The efficacy and memory effects of oral triazolam premedication in highly anxious dental patients. Anesth Prog. 1994;41(3):70-6. PMID: 8934963.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/8934963/',
    ),
  ],
  'Propranolol': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, quádruplo-cego e controlado por placebo (52 pacientes com fobia ou alta ansiedade a exodontias) observou que o propranolol perioperatório não superou o placebo na redução de fobia traumática em 1 mês, indicando ação voltada aos sintomas autonômicos agudos.',
      reference:
          'Steenen SA, Su N, van Westrhenen R, van Wijk AJ, Tjia DSL, de Lange J, et al. Perioperative Propranolol Against Dental Anxiety: A Randomized Controlled Trial. Front Psychiatry. 2022;13:842353. doi: 10.3389/fpsyt.2022.842353. PMID: 35264990.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/35264990/',
    ),
    ResearchStudy(
      summary:
          'Estudo clínico hemodinâmico com concentrações plasmáticas de epinefrina equivalentes às da anestesia local odontológica mostrou que o propranolol reduz em ~45% a depuração da epinefrina e induz predomínio alfa-adrenérgico (elevação pressórica e bradicardia reflexa).',
      reference:
          'Ichinohe T, Igarashi O, Kaneko Y. The influence of propranolol on the cardiovascular effects and plasma clearance of epinephrine. Anesth Prog. 1991;38(6):217-20. PMID: 1842159.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/1842159/',
    ),
  ],
  'Hidroxizina': [
    ResearchStudy(
      summary:
          'Revisão abrangente de 24 estudos sobre sedação oral com hidroxizina em odontopediatria concluiu que a monoterapia nas doses recomendadas é segura (principais efeitos: sonolência e xerostomia), ocorrendo complicações respiratórias apenas por sinergismo em polifarmácia.',
      reference:
          'Kim T, Kim K, Kim S, Kim J. Safety of hydroxyzine in the sedation of pediatric dental patients. J Dent Anesth Pain Med. 2022;22(6):395-404. doi: 10.17245/jdapm.2022.22.6.395. PMID: 36601135.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/36601135/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e cruzado em crianças não colaboradoras de 2 a 6 anos mostrou que a associação oral de midazolam + hidroxizina obteve maior taxa de sucesso sedativo (64,3%) do que hidrato de cloral + hidroxizina, mantendo SpO2 estável.',
      reference:
          'Fallahinejad Ghajari M, Vahid Golpayegani M, Bargrizan M, Ansari G, Shayeghi S. Sedative Effect of Oral Midazolam/Hydroxyzine versus Chloral Hydrate/Hydroxyzine on 2-6 Year-Old Uncooperative Dental Patients: A Randomized Clinical Trial. J Dent (Tehran). 2014;11(1):93-9. PMID: 24910681.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24910681/',
    ),
  ],
  'Prometazina': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado cruzado em crianças não colaboradoras submetidas a tratamento odontológico demonstrou que a associação óxido nitroso + prometazina produziu sedação eficaz e parâmetros fisiológicos normais, embora menos profunda na fase inicial que óxido nitroso + midazolam.',
      reference:
          'Mozafar S, Bargrizan M, Vahid Golpayegani M, Shayeghi S, Ahmadi R. Comparison of nitrous oxide/midazolam and nitrous oxide/promethazine for pediatric dental sedation: A randomized, cross-over, clinical trial. Dent Res J (Isfahan). 2018;15(6):411-9. PMID: 30534169.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30534169/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado em pacientes odontopediátricos mostrou que a adição de prometazina oral (1,1 mg/kg) à cetamina eliminou a ocorrência de vômitos trans/pós-operatórios (0% vs. 27% com cetamina isolada), evidenciando sua utilidade antiemética e sedativa.',
      reference:
          'Bui T, Redden RJ, Murphy S. A comparison study between ketamine and ketamine-promethazine combination for oral sedation in pediatric dental patients. Anesth Prog. 2002;49(1):14-8. PMID: 12779109.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/12779109/',
    ),
  ],
  'Cetamina': [
    ResearchStudy(
      summary:
          'Revisão sistemática de 25 ensaios clínicos em sedação odontopediátrica encontrou evidência positiva em 22 estudos de que a cetamina (isolada ou combinada, por via oral, intranasal ou parenteral) reduz ansiedade e não cooperação em ambiente monitorado.',
      reference:
          'Oh S, Kingsley K. Efficacy of Ketamine in Pediatric Sedation Dentistry: A Systematic Review. Compend Contin Educ Dent. 2018;39(5):e1-e4. PMID: 29714490.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/29714490/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 5 ensaios clínicos randomizados (308 crianças) demonstrou que a combinação dexmedetomidina + cetamina reduziu significativamente os escores de dor e ansiedade em procedimentos odontológicos pediátricos sem aumentar eventos adversos.',
      reference:
          'Abuokal AAK, Rihan M, Hjazi AA, Elemam AIMI, Mohamed MMRAE. Safety and efficacy of dexmedetomidine-ketamine combination vs dexmedetomidine alone for pediatric dental sedation: a systematic review and meta-analysis. J Evid Based Dent Pract. 2025;25(3):102158. doi: 10.1016/j.jebdp.2025.102158. PMID: 40716825.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/40716825/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // BETALACTÂMICOS
  // ---------------------------------------------------------------------------
  'Amoxicilina': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (23 ensaios, 3.206 participantes) mostrou que antibióticos profiláticos (sobretudo amoxicilina) reduzem infecção pós-exodontia de terceiros molares inclusos em ~66%, mas exigem tratar 19 pacientes saudáveis para prevenir 1 infecção, recomendando uso criterioso.',
      reference:
          'Lodi G, Azzi L, Varoni EM, Pentenero M, Del Fabbro M, Carrassi A, et al. Antibiotics to prevent complications following tooth extractions. Cochrane Database Syst Rev. 2021;2(2):CD003811. doi: 10.1002/14651858.CD003811.pub3. PMID: 33624847.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/33624847/',
    ),
    ResearchStudy(
      summary:
          'Diretriz científica da American Heart Association (2021) reafirmou a amoxicilina oral 2 g (30 a 60 min antes de procedimentos odontológicos invasivos) como primeira escolha na profilaxia de endocardite apenas para cardiopatas de altíssimo risco, retirando a clindamicina das alternativas.',
      reference:
          'Wilson WR, Gewitz M, Lockhart PB, Bolger AF, DeSimone DC, Kazi DS, et al. Prevention of Viridans Group Streptococcal Infective Endocarditis: A Scientific Statement From the American Heart Association. Circulation. 2021;143(20):e963-e978. doi: 10.1161/CIR.0000000000000969. PMID: 33853363.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/33853363/',
    ),
  ],
  'Amoxicilina + Clavulanato': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise em cirurgia de terceiros molares demonstrou que amoxicilina + ácido clavulânico reduziu significativamente o risco de infecção pós-operatória (RR 0,21), porém apresentou maior incidência de efeitos adversos gastrointestinais que a amoxicilina isolada.',
      reference:
          'Menon RK, Gopinath D, Li KY, Leung YY, Botelho MG. Does the use of amoxicillin/amoxicillin-clavulanic acid in third molar surgery reduce the risk of postoperative infection? A systematic review with meta-analysis. Int J Oral Maxillofac Surg. 2019;48(2):263-73. doi: 10.1016/j.ijom.2018.08.002. PMID: 30145064.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30145064/',
    ),
    ResearchStudy(
      summary:
          'Metanálise de 10 ensaios duplo-cegos (1.997 exodontias) verificou redução estatisticamente significativa de infecção/alveolite com amoxicilina + clavulanato (RR 0,215), mas desaconselhou prescrição profilática rotineira em pacientes saudáveis pelo NNT elevado (18) e risco de resistência.',
      reference:
          'Arteagoitia MI, Barbier L, Santamaría J, Santamaría G, Ramos E. Efficacy of amoxicillin and amoxicillin/clavulanic acid in the prevention of infection and dry socket after third molar extraction. A systematic review and meta-analysis. Med Oral Patol Oral Cir Bucal. 2016;21(4):e494-504. doi: 10.4317/medoral.21139. PMID: 26946211.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/26946211/',
    ),
  ],
  'Cefalexina': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane sobre profilaxia antibiótica de endocardite bacteriana antes de procedimentos odontológicos analisou as evidências disponíveis e ressaltou a necessidade de pesar riscos e benefícios individuais, reservando cefalosporinas como a cefalexina a alérgicos sem anafilaxia à penicilina.',
      reference:
          'Rutherford SJ, Glenny AM, Roberts G, Hooper L, Worthington HV. Antibiotic prophylaxis for preventing bacterial endocarditis following dental procedures. Cochrane Database Syst Rev. 2022;5(5):CD003813. doi: 10.1002/14651858.CD003813.pub5. PMID: 35536541.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/35536541/',
    ),
    ResearchStudy(
      summary:
          'Estudo multicêntrico de mundo real com 355 adultos com infecções odontogênicas agudas observou melhora clínica em 98,3% dos pacientes tratados com formulação baseada em cefalexina, com tempo médio de resolução (4,6 dias) e tolerabilidade comparáveis à amoxicilina + clavulanato.',
      reference:
          'Banerjee K, Kakkar A, Shamsi KA, Bansal D, Mathur P, Potode NM, et al. Effectiveness of Oral Cephalexin-Clavulanic Acid, Cefuroxime, and Amoxicillin-Clavulanic Acid in the Management of Dental Infections: A Real-World, Retrospective, Electronic Medical Record-Based Study in India. Drugs Real World Outcomes. 2024;11(1):53-68. doi: 10.1007/s40801-023-00406-x. PMID: 38109028.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/38109028/',
    ),
  ],
  'Ampicilina': [
    ResearchStudy(
      summary:
          'Estudo clínico com 294 pacientes hospitalizados por infecções odontogênicas graves de cabeça e pescoço demonstrou elevada sensibilidade bacteriana à ampicilina (isolada ou com sulbactam) associada à drenagem cirúrgica, superando significativamente as taxas de suscetibilidade à clindamicina.',
      reference:
          'Zirk M, Buller J, Goeddertz P, Rothamel D, Dreiseidler T, Zöller JE, et al. Empiric systemic antibiotics for hospitalized patients with severe odontogenic infections. J Craniomaxillofac Surg. 2016;44(8):1081-8. doi: 10.1016/j.jcms.2016.05.019. PMID: 27369813.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/27369813/',
    ),
    ResearchStudy(
      summary:
          'Análise clínica de 350 casos de infecções odontogênicas cervicais profundas originadas na mandíbula confirmou eficácia empírica consistente da ampicilina/sulbactam parenteral combinada à drenagem cirúrgica na queda de proteína C-reativa, leucócitos e tempo de internação.',
      reference:
          'Zirk M, Zoeller JE, Peters F, Ringendahl L, Buller J, Kreppel M. Cefazolin versus ampicillin/sulbactam as an empiric antibiosis in severe odontogenic neck infection descending from the lower jaw-retrospective analysis of 350 cases. Clin Oral Investig. 2021;25(2):563-70. doi: 10.1007/s00784-020-03492-1. PMID: 32779014.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/32779014/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // MACROLÍDEOS
  // ---------------------------------------------------------------------------
  'Azitromicina': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 28 ensaios randomizados sobre antimicrobianos sistêmicos adjuvantes à raspagem periodontal identificou redução significativa de profundidade de sondagem, figurando a azitromicina entre os esquemas com benefício clínico documentado após amoxicilina + metronidazol.',
      reference:
          'Teughels W, Feres M, Oud V, Martín C, Matesanz P, Herrera D. Adjunctive effect of systemic antimicrobials in periodontitis therapy: A systematic review and meta-analysis. J Clin Periodontol. 2020;47(Suppl 22):257-81. doi: 10.1111/jcpe.13264. PMID: 31994207.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/31994207/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática comparando azitromicina versus amoxicilina + metronidazol como adjuvantes à instrumentação subgengival na periodontite observou desfechos clínicos semelhantes em bolsas moderadas, destacando a posologia curta da azitromicina para adesão em alérgicos a betalactâmicos.',
      reference:
          'Kaufmann ME, Lenherr P, Walter C, Wiedemeier DB, Attin T, Schmidlin PR. Systemically administered amoxicillin/metronidazole versus azithromycin as adjuncts to subgingival instrumentation during non-surgical periodontal therapy. A systematic review. Swiss Dent J. 2020;130(7-8):572-83. doi: 10.61872/sdj-2020-07-08-01. PMID: 32515568.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/32515568/',
    ),
  ],
  'Eritromicina': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego em exodontias comparou eritromicina oral (1 g) e clindamicina (600 mg) na profilaxia de endocardite, demonstrando atividade contra a maioria dos estreptococos viridans isolados, mas sem eliminar a bacteremia imediata pós-extração.',
      reference:
          'Hall G, Nord CE, Heimdahl A. Elimination of bacteraemia after dental extraction: comparison of erythromycin and clindamycin for prophylaxis of infective endocarditis. J Antimicrob Chemother. 1996;37(4):783-95. doi: 10.1093/jac/37.4.783. PMID: 8722544.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/8722544/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática de 21 estudos prospectivos (1.506 pacientes com infecções odontogênicas) identificou taxas elevadas de resistência bacteriana à eritromicina em Peptostreptococcus, Prevotella, Bacteroides e gram-negativos, explicando sua substituição por opções mais modernas.',
      reference:
          'Ardila CM, Bedoya-García JA. Antimicrobial resistance in patients with odontogenic infections: A systematic scoping review of prospective and experimental studies. J Clin Exp Dent. 2022;14(10):e834-e845. doi: 10.4317/jced.59830. PMID: 36320675.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/36320675/',
    ),
  ],
  'Claritromicina': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e controlado por placebo (40 pacientes com periodontite crônica) demonstrou que claritromicina oral (500 mg 12/12h por 3 dias) associada à raspagem aumentou significativamente a redução de bolsas, o ganho de inserção e a redução de periodontopatógenos em até 9 meses.',
      reference:
          'Pradeep AR, Kathariya R. Clarithromycin, as an adjunct to non surgical periodontal therapy for chronic periodontitis: a double blinded, placebo controlled, randomized clinical trial. Arch Oral Biol. 2011;56(10):1112-9. doi: 10.1016/j.archoralbio.2011.03.021. PMID: 21529775.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21529775/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego com 30 pacientes com periodontite verificou que a claritromicina adjuvante à raspagem e alisamento radicular proporcionou maior redução da profundidade de sondagem e das contagens de Aggregatibacter actinomycetemcomitans e Porphyromonas gingivalis aos 3 meses.',
      reference:
          'Suryaprasanna J, Radhika PL, Karunakar P, Rekharani K, Faizuddin U, Manojkumar MG, et al. Evaluating the effectiveness of clarithromycin as an adjunct to scaling and root planing: A randomized clinical trial. J Indian Soc Periodontol. 2018;22(6):529-34. doi: 10.4103/jisp.jisp_254_18. PMID: 30631232.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/30631232/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // TETRACICLINAS
  // ---------------------------------------------------------------------------
  'Doxiciclina': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios randomizados controlados por placebo demonstrou que a doxiciclina em dose subantimicrobiana (20 mg 12/12h por 3 meses) associada à raspagem melhora significativamente o nível de inserção clínica e a profundidade de sondagem a longo prazo, por inibição de colagenases.',
      reference:
          'Sgolastra F, Petrucci A, Gatto R, Giannoni M, Monaco A. Long-term efficacy of subantimicrobial-dose doxycycline as an adjunctive treatment to scaling and root planing: a systematic review and meta-analysis. J Periodontol. 2011;82(11):1570-81. doi: 10.1902/jop.2011.110026. PMID: 21417590.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21417590/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 6 ensaios clínicos randomizados em pacientes diabéticos com periodontite mostrou que a adição rotineira de doxiciclina sistêmica antimicrobiana à raspagem não trouxe ganho adicional significativo de inserção ou de HbA1c frente à terapia mecânica isolada.',
      reference:
          'Yap KCH, Pulikkotil SJ. Systemic doxycycline as an adjunct to scaling and root planing in diabetic patients with periodontitis: a systematic review and meta-analysis. BMC Oral Health. 2019;19(1):209. doi: 10.1186/s12903-019-0873-7. PMID: 31488125.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/31488125/',
    ),
  ],
  'Minociclina': [
    ResearchStudy(
      summary:
          'Ensaio clínico multicêntrico randomizado de fase 3 com 748 pacientes com periodontite moderada a avançada demonstrou que microesferas subgengivais de minociclina associadas à raspagem proporcionaram redução de profundidade de sondagem significativamente superior à raspagem isolada até 9 meses.',
      reference:
          'Williams RC, Paquette DW, Offenbacher S, Adams DF, Armitage GC, Bray K, et al. Treatment of periodontitis by local administration of minocycline microspheres: a controlled trial. J Periodontol. 2001;72(11):1535-44. doi: 10.1902/jop.2001.72.11.1535. PMID: 11759865.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/11759865/',
    ),
    ResearchStudy(
      summary:
          'Análise randomizada com 271 tabagistas com periodontite crônica comprovou que a liberação local de microesferas de minociclina associada à raspagem aumentou significativamente a redução de bolsas periodontais (≥5 mm) aos 9 meses frente à terapia mecânica isolada.',
      reference:
          'Paquette D, Oringer R, Lessem J, Offenbacher S, Genco R, Persson GR, et al. Locally delivered minocycline microspheres for the treatment of periodontitis in smokers. J Clin Periodontol. 2003;30(9):787-94. doi: 10.1034/j.1600-051x.2003.00375.x. PMID: 12956654.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/12956654/',
    ),
  ],
  'Tetraciclina': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado (60 sítios periodontais) demonstrou que fibras subgengivais de liberação controlada de tetraciclina associadas à raspagem reduziram significativamente a profundidade de sondagem, o índice de placa e o sangramento sulcular em 3 meses frente à raspagem isolada.',
      reference:
          'Thakuria A, Agarwal S, Madan E, Sharma K, Fatima Z. Comparative Evaluation of Subgingivally Delivered Tetracycline Fibers and Aloe Vera Gel as an Adjunct to Scaling and Root Planing in Treatment of Chronic Periodontitis: A Randomized Controlled Clinical Trial. J Pharm Bioallied Sci. 2024;16(Suppl 4):S3206-S3208. doi: 10.4103/jpbs.jpbs_700_24. PMID: 39926756.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/39926756/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 75 bolsas periodontais (5 a 10 mm) confirmou que a aplicação local de fibras de tetraciclina como adjuvante à raspagem e alisamento radicular promoveu maior redução de sangramento e profundidade de bolsa aos 3 meses que a raspagem isolada.',
      reference:
          'Gupta C, Agarwal S, Madan E, Sharma K, Agha N, Agrawal K. Comparative Evaluation of Subgingivally Delivered Titanium Prepared Platelet Rich Fibrin (T-PRF) and Tetracycline Fibers as an Adjunct to Scaling and Root Planning in Treatment of Periodontitis: A Randomized Controlled Clinical Trial. J Pharm Bioallied Sci. 2025;17(Suppl 4):S3376-S3378. doi: 10.4103/jpbs.jpbs_1436_25. PMID: 41523001.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/41523001/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // CLINDAMICINAS
  // ---------------------------------------------------------------------------
  'Clindamicina': [
    ResearchStudy(
      summary:
          'Ensaio clínico multicêntrico, randomizado e duplo-cego em pacientes com abscessos odontogênicos tratados cirurgicamente demonstrou eficácia clínica equivalente da clindamicina oral (300 mg 4x/dia) frente à moxifloxacina na resolução do abscesso, embora com mais eventos adversos gastrointestinais.',
      reference:
          'Cachovan G, Böger RH, Giersdorf I, Hallier O, Streichert T, Haddad M, et al. Comparative efficacy and safety of moxifloxacin and clindamycin in the treatment of odontogenic abscesses and inflammatory infiltrates: a phase II, double-blind, randomized trial. Antimicrob Agents Chemother. 2011;55(3):1142-7. doi: 10.1128/AAC.01267-10. PMID: 21173173.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21173173/',
    ),
    ResearchStudy(
      summary:
          'Estudo de coorte em veteranos norte-americanos que desenvolveram infecção por Clostridioides difficile até 30 dias após prescrição odontológica destacou os dentistas como principais prescritores de clindamicina e apontou que 80% das prescrições estavam fora das diretrizes clínicas.',
      reference:
          'Wilson GM, Evans CT, Fitzpatrick MA, Poggensee L, Gibson G, Jurasic MM, et al. Clostridioides difficile infection following dental antibiotic prescriptions in a cohort of US veterans. Infect Control Hosp Epidemiol. 2023;44(3):494-6. doi: 10.1017/ice.2021.516. PMID: 35188097.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/35188097/',
    ),
  ],
  'Clindamicina (Tópica)': [
    ResearchStudy(
      summary:
          'Ensaio clínico controlado com 50 pacientes com periodontite crônica demonstrou que a aplicação subgengival de gel de clindamicina após raspagem e alisamento radicular promoveu redução média de 2,42 mm na profundidade de bolsa e ganho adicional de inserção clínica em 6 meses.',
      reference:
          'Pejčić A, Kojović D, Minić I, Mirković D, Denić M, Stojanović M. Therapeutic efficacy of clindamycin gel as an adjunct to scaling and root planing therapy in chronic periodontal disease. Acta Clin Croat. 2015;54(1):46-51. PMID: 26058242.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/26058242/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico controlado por placebo em bolsas periodontais maiores que 5 mm mostrou que a inserção subgengival de gel de clindamicina a 1% associada à raspagem reduziu significativamente bactérias anaeróbias pigmentadas de negro e bastonetes móveis gram-negativos.',
      reference:
          'Sauvêtre E, Glupczynsky Y, Labbé M, Yourassowsky E, Pourtois M. The effect of clindamycin gel insert in periodontal pockets, as observed on smears and cultures. Infection. 1993;21(4):245-7. doi: 10.1007/BF01728900. PMID: 8225629.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/8225629/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // METRONIDAZOL
  // ---------------------------------------------------------------------------
  'Metronidazol': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos randomizados na periodontite crônica demonstrou que a associação sistêmica de metronidazol + amoxicilina adjuvante à raspagem promove ganho adicional significativo de inserção clínica e redução de profundidade de sondagem.',
      reference:
          'Sgolastra F, Gatto R, Petrucci A, Monaco A. Effectiveness of systemic amoxicillin/metronidazole as adjunctive therapy to scaling and root planing in the treatment of chronic periodontitis: a systematic review and meta-analysis. J Periodontol. 2012;83(10):1257-69. doi: 10.1902/jop.2012.110625. PMID: 22220767.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/22220767/',
    ),
    ResearchStudy(
      summary:
          'Metanálise de 6 ensaios clínicos randomizados em periodontite agressiva generalizada confirmou que metronidazol + amoxicilina associados à raspagem de boca toda aumentaram significativamente o ganho de inserção (+0,42 mm) e a redução de bolsas (+0,58 mm), sem aumento significativo de eventos adversos.',
      reference:
          'Sgolastra F, Petrucci A, Gatto R, Monaco A. Effectiveness of systemic amoxicillin/metronidazole as an adjunctive therapy to full-mouth scaling and root planing in the treatment of aggressive periodontitis: a systematic review and meta-analysis. J Periodontol. 2012;83(6):731-43. doi: 10.1902/jop.2011.110432. PMID: 22050545.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/22050545/',
    ),
  ],
  'Metronidazol (Gel)': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado de boca dividida avaliou o gel subgengival de metronidazol a 25% na periodontite do adulto, observando melhora transitória nas primeiras 4 semanas, porém sem benefício adicional sobre a raspagem subgengival bem executada em casos leves a moderados.',
      reference:
          'Awartani FA, Zulqarnain BJ. Comparison of the clinical effects of subgingival application of metronidazole 25% gel and scaling in the treatment of adult periodontitis. Quintessence Int. 1998;29(1):41-8. PMID: 9611474.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9611474/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 90 pacientes com periodontite moderada a avançada comparou raspagem ultrassônica isolada, com metronidazol sistêmico ou com duas aplicações de gel de metronidazol a 25%, verificando reduções clínicas semelhantes (~1,7 mm) aos 6 meses e reforçando que o uso tópico não deve ser rotineiro.',
      reference:
          'Palmer RM, Matthews JP, Wilson RF. Adjunctive systemic and locally delivered metronidazole in the treatment of periodontitis: a controlled clinical study. Br Dent J. 1998;184(11):548-52. doi: 10.1038/sj.bdj.4809695. PMID: 9682550.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9682550/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // ANTIFÚNGICOS
  // ---------------------------------------------------------------------------
  'Nistatina': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos randomizados demonstrou que a nistatina tópica é significativamente superior ao placebo na estomatite protética e que maior tempo de contato na mucosa (pastilhas ou associação com suspensão por até 4 semanas) eleva a cura micológica.',
      reference:
          'Lyu X, Zhao C, Yan ZM, Hua H. Efficacy of nystatin for the treatment of oral candidiasis: a systematic review and meta-analysis. Drug Des Devel Ther. 2016;10:1161-71. doi: 10.2147/DDDT.S100795. PMID: 27042008.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/27042008/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos confirmou que a suspensão oral de nistatina promove remissão clínica da estomatite protética e redução significativa das unidades formadoras de colônias de Candida tanto na mucosa palatina quanto na superfície das próteses.',
      reference:
          'Rai A, Misra SR, Panda S, Sokolowski G, Mishra L, Das R, et al. Nystatin Effectiveness in Oral Candidiasis Treatment: A Systematic Review & Meta-Analysis of Clinical Trials. Life (Basel). 2022;12(11):1677. doi: 10.3390/life12111677. PMID: 36362833.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/36362833/',
    ),
  ],
  'Fluconazol': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 167 pacientes imunossuprimidos (HIV/AIDS) com candidíase orofaríngea demonstrou taxa de cura clínica (87% vs. 52%) e erradicação micológica (60% vs. 6%) significativamente maiores com fluconazol sistêmico 100 mg/dia do que com nistatina tópica.',
      reference:
          'Pons V, Greenspan D, Lozada-Nur F, McPhail L, Gallant JE, Tunkel A, et al. Oropharyngeal candidiasis in patients with AIDS: randomized comparison of fluconazole versus nystatin oral suspensions. Clin Infect Dis. 1997;24(6):1204-7. doi: 10.1086/513664. PMID: 9195083.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9195083/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico multicêntrico e randomizado com 350 pacientes com candidíase orofaríngea confirmou elevada taxa de sucesso clínico (92,5%) e micológico (68%) após 14 dias de fluconazol (200 mg no dia 1, seguidos de 100 mg/dia), consolidando-o como padrão sistêmico.',
      reference:
          'Vazquez JA, Skiest DJ, Nieto L, Northland R, Sanne I, Gogate J, et al. A multicenter randomized trial evaluating posaconazole versus fluconazole for the treatment of oropharyngeal candidiasis in subjects with HIV/AIDS. Clin Infect Dis. 2006;42(8):1179-86. doi: 10.1086/501457. PMID: 16575739.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/16575739/',
    ),
  ],
  'Itraconazol': [
    ResearchStudy(
      summary:
          'Ensaio clínico multicêntrico randomizado com 179 pacientes com candidíase orofaríngea mostrou que a solução oral de itraconazol (200 mg/dia por 7 ou 14 dias) atingiu até 97% de resposta clínica, sendo equivalente ao fluconazol 100 mg/dia por 14 dias.',
      reference:
          'Graybill JR, Vazquez J, Darouiche RO, Morhart R, Greenspan D, Tuazon C, et al. Randomized trial of itraconazole oral solution for oropharyngeal candidiasis in HIV/AIDS patients. Am J Med. 1998;104(1):33-9. doi: 10.1016/s0002-9343(97)00307-0. PMID: 9528717.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9528717/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado e duplo-cego com 244 pacientes demonstrou que a solução oral de itraconazol (100 mg/dia por 14 dias) obteve 90% de resposta clínica completa ou acentuada na candidíase orofaríngea, equivalente às cápsulas de fluconazol e com boa tolerabilidade.',
      reference:
          'Phillips P, De Beule K, Frechette G, Tchamouroff S, Vandercam B, Weitner L, et al. A double-blind comparison of itraconazole oral solution and fluconazole capsules for the treatment of oropharyngeal candidiasis in patients with AIDS. Clin Infect Dis. 1998;26(6):1368-73. doi: 10.1086/516342. PMID: 9636865.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/9636865/',
    ),
  ],
  'Miconazol (Gel Oral)': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 17 ensaios clínicos randomizados sobre candidíase oral demonstrou que o miconazol foi mais eficaz que a nistatina na candidíase pseudomembranosa e que a apresentação em gel oral apresentou menor taxa de recidiva que outras formulações tópicas.',
      reference:
          'Zhang LW, Fu JY, Hua H, Yan ZM. Efficacy and safety of miconazole for oral candidiasis: a systematic review and meta-analysis. Oral Dis. 2016;22(3):185-95. doi: 10.1111/odi.12380. PMID: 26456226.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/26456226/',
    ),
    ResearchStudy(
      summary:
          'Análise clínica e farmacocinética de casos publicados demonstrou que o miconazol em gel oral, mesmo aplicado topicamente, é absorvido em grau suficiente para inibir fortemente o CYP2C9, provocando elevações graves do INR e hemorragias em usuários de varfarina.',
      reference:
          'Miki A, Ohtani H, Sawada Y. Warfarin and miconazole oral gel interactions: analysis and therapy recommendations based on clinical data and a pharmacokinetic model. J Clin Pharm Ther. 2011;36(6):642-50. doi: 10.1111/j.1365-2710.2010.01229.x. PMID: 21143257.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21143257/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // ANTISSÉPTICOS
  // ---------------------------------------------------------------------------
  'Clorexidina 0,12%': [
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (51 ensaios, 5.345 participantes) encontrou evidência de alta qualidade de grande redução do biofilme dental e redução da gengivite com bochechos de clorexidina adjuvantes à higiene mecânica, mas com manchamento extrínseco significativo a partir de 4 semanas.',
      reference:
          'James P, Worthington HV, Parnell C, Harding M, Lamont T, Cheung A, et al. Chlorhexidine mouthrinse as an adjunctive treatment for gingival health. Cochrane Database Syst Rev. 2017;3(3):CD008676. doi: 10.1002/14651858.CD008676.pub2. PMID: 28362061.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28362061/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática Cochrane (49 ensaios, 6.771 pacientes) demonstrou que bochechos com clorexidina (0,12% ou 0,2%) antes e após exodontias reduzem substancialmente o risco de alveolite seca (OR 0,38), com eficácia preventiva semelhante à do gel intra-alveolar.',
      reference:
          'Daly BJM, Sharif MO, Jones K, Worthington HV, Beattie A. Local interventions for the management of alveolar osteitis (dry socket). Cochrane Database Syst Rev. 2022;9(9):CD006968. doi: 10.1002/14651858.CD006968.pub3. PMID: 36156769.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/36156769/',
    ),
  ],
  'Peróxido de Hidrogênio 3%': [
    ResearchStudy(
      summary:
          'Revisão sistemática de 10 estudos clínicos mostrou que colutórios de peróxido de hidrogênio em curto prazo não impedem de forma consistente o acúmulo de placa como monoterapia, embora o uso adjuvante oxigenante possa reduzir a vermelhidão gengival.',
      reference:
          'Hossainian N, Slot DE, Afennich F, Van der Weijden GA. The effects of hydrogen peroxide mouthwashes on the prevention of plaque and gingival inflammation: a systematic review. Int J Dent Hyg. 2011;9(3):171-81. doi: 10.1111/j.1601-5037.2010.00492.x. PMID: 21356027.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/21356027/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática avaliando bochechos com peróxido de hidrogênio (majoritariamente diluído a 1,5%) verificou superioridade frente ao placebo na redução de inflamação gengival e bactérias orais, porém eficácia antimicrobiana e antiplaca claramente inferior à da clorexidina.',
      reference:
          'Muniz FWMG, Cavagni J, Langa GPJ, Stewart B, Malheiros Z, Rösing CK. A Systematic Review of the Effect of Oral Rinsing with H2O2 on Clinical and Microbiological Parameters Related to Plaque, Gingivitis, and Microbes. Int J Dent. 2020;2020:8841722. doi: 10.1155/2020/8841722. PMID: 33178277.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/33178277/',
    ),
  ],
  'Povidona-Iodo 10%': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos randomizados demonstrou que a irrigação/enxágue com povidona-iodo como adjuvante à raspagem e alisamento radicular proporciona redução adicional pequena, porém estatisticamente significativa (-0,28 mm), na profundidade de bolsas periodontais.',
      reference:
          'Sahrmann P, Puhan MA, Attin T, Schmidlin PR. Systematic review on the effect of rinsing with povidone-iodine during nonsurgical periodontal therapy. J Periodontal Res. 2010;45(2):153-64. doi: 10.1111/j.1600-0765.2009.01232.x. PMID: 19909406.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/19909406/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise atualizada (15 ensaios clínicos randomizados) confirmou que o uso adjuvante de povidona-iodo durante a terapia periodontal não cirúrgica melhora modestamente o ganho de inserção clínica em 6 e 12 meses e a profundidade de sondagem em 12 meses.',
      reference:
          'Svellenti L, Karacic J, Herzog J, Tanner M, Sahrmann P. Effects of Rinsing with Povidone-Iodine during Step II Periodontal Therapy: A Systematic Review and Meta-Analysis. J Clin Med. 2024;13(7):2111. doi: 10.3390/jcm13072111. PMID: 38610876.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/38610876/',
    ),
  ],

  // ---------------------------------------------------------------------------
  // ANTI-INFLAMATÓRIOS ESTEROIDAIS (CORTICOSTEROIDES)
  // ---------------------------------------------------------------------------
  'Dexametasona': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos de boca dividida em cirurgia de terceiros molares inferiores demonstrou que a dexametasona preemptiva supera os AINEs e a metilprednisolona na redução de edema facial e trismo nos primeiros 7 dias pós-operatórios.',
      reference:
          'Falci SGM, Lima TC, Martins CC, Dos Santos CRR, Pinheiro MLP. Preemptive Effect of Dexamethasone in Third-Molar Surgery: A Meta-Analysis. Anesth Prog. 2017;64(3):136-43. doi: 10.2344/anpr-64-05-08. PMID: 28858550.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28858550/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 17 ensaios clínicos concluiu que a injeção submucosa de dexametasona na cirurgia de terceiros molares inferiores inclusos reduz significativamente a dor pós-operatória precoce e tardia (NNT 4) e o edema precoce (NNT 5).',
      reference:
          'O\'Hare PE, Wilson BJ, Loga MG, Ariyawardana A. Effect of submucosal dexamethasone injections in the prevention of postoperative pain, trismus, and oedema associated with mandibular third molar surgery: a systematic review and meta-analysis. Int J Oral Maxillofac Surg. 2019;48(11):1456-69. doi: 10.1016/j.ijom.2019.04.010. PMID: 31078366.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/31078366/',
    ),
  ],
  'Prednisona': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, triplo-cego e de boca dividida (64 exodontias de terceiros molares inferiores) com avaliação facial tridimensional demonstrou que dose única pré-operatória de prednisona reduziu significativamente o edema facial e a dor no 2º e no 7º dia.',
      reference:
          'Antonelli A, Barone S, Bennardo F, Giudice A. Three-dimensional facial swelling evaluation of pre-operative single-dose of prednisone in third molar surgery: a split-mouth randomized controlled trial. BMC Oral Health. 2023;23(1):614. doi: 10.1186/s12903-023-03334-y. PMID: 37653378.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/37653378/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e controlado por placebo com 60 pacientes com estomatite aftosa recorrente refratária à terapia tópica demonstrou que a prednisona oral em esquema regressivo acelerou significativamente a cessação da dor e a cicatrização das úlceras.',
      reference:
          'Femiano F, Buonaiuto C, Gombos F, Lanza A, Cirillo N. Pilot study on recurrent aphthous stomatitis (RAS): a randomized placebo-controlled trial for the comparative therapeutic effects of systemic prednisone and systemic montelukast in subjects unresponsive to topical therapy. Oral Surg Oral Med Oral Pathol Oral Radiol Endod. 2010;109(3):402-7. doi: 10.1016/j.tripleo.2009.10.024. PMID: 19926502.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/19926502/',
    ),
  ],
  'Betametasona': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 59 pacientes com líquen plano oral erosivo mostrou que duas aplicações intralesionais semanais de betametasona (1,4 mg) obtiveram maior taxa de cicatrização (93,1% vs. 66,7%) e menor recidiva em 3 meses do que a triancinolona intralesional.',
      reference:
          'Liu C, Xie B, Yang Y, Lin D, Wang C, Lin M, et al. Efficacy of intralesional betamethasone for erosive oral lichen planus and evaluation of recurrence: a randomized, controlled trial. Oral Surg Oral Med Oral Pathol Oral Radiol. 2013;116(5):584-90. doi: 10.1016/j.oooo.2013.07.023. PMID: 24119523.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24119523/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado com 49 pacientes com líquen plano oral moderado a grave demonstrou que a minipulsoterapia oral com betametasona alcançou eficácia global semelhante à pasta tópica de triancinolona 0,1%, porém com resposta sintomática significativamente mais rápida nas lesões erosivas.',
      reference:
          'Malhotra AK, Khaitan BK, Sethuraman G, Sharma VK. Betamethasone oral mini-pulse therapy compared with topical triamcinolone acetonide (0.1%) paste in oral lichen planus: A randomized comparative study. J Am Acad Dermatol. 2008;58(4):596-602. doi: 10.1016/j.jaad.2007.11.022. PMID: 18158199.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/18158199/',
    ),
  ],
  'Metilprednisolona': [
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de ensaios clínicos randomizados (2025) confirmou que a metilprednisolona reduz com segurança dor, edema e limitação de abertura bucal após exodontia de terceiros molares inclusos, com destaque na preservação da distância interincisal em 48 horas e 7 dias.',
      reference:
          'Libório H, Borges T, Pereira M, Ross W, Fernandes JC, Fernandes GV, et al. The use of methylprednisolone after third molar surgery. A systematic review and meta-analysis of randomized controlled trials. Med Oral Patol Oral Cir Bucal. 2025;30(1):e86-e96. doi: 10.4317/medoral.26842. PMID: 39724528.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/39724528/',
    ),
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego, controlado por placebo e de boca dividida demonstrou que dose única oral pré-operatória de metilprednisolona (40 a 80 mg, 1 hora antes) reduziu significativamente dor, edema, trismo e consumo de analgésicos nos 7 dias após exodontia de terceiros molares.',
      reference:
          'Acham S, Klampfl A, Truschnegg A, Kirmeier R, Sandner-Kiesling A, Jakse N. Beneficial effect of methylprednisolone after mandibular third molar surgery: a randomized, double-blind, placebo-controlled split-mouth trial. Clin Oral Investig. 2013;17(7):1693-700. doi: 10.1007/s00784-012-0867-1. PMID: 23108628.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/23108628/',
    ),
  ],
  'Hidrocortisona': [
    ResearchStudy(
      summary:
          'Revisão crítica da literatura com proposta de diretriz clínica demonstrou que o risco de crise adrenal em procedimentos odontológicos sob anestesia local é muito baixo, dispensando suplementação rotineira de corticoide em usuários crônicos, reservada a cirurgias sob anestesia geral ou alto estresse.',
      reference:
          'Gibson N, Ferguson JW. Steroid cover for dental patients on long-term steroid medication: proposed clinical guidelines based upon a critical review of the literature. Br Dent J. 2004;197(11):681-5. doi: 10.1038/sj.bdj.4811857. PMID: 15592544.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/15592544/',
    ),
    ResearchStudy(
      summary:
          'Guia clínico sobre manejo odontológico na insuficiência adrenal primária (doença de Addison) detalha os protocolos de suplementação com hidrocortisona antes de extrações e cirurgias orais para prevenir crise adrenal aguda hipotensiva.',
      reference:
          'Henderson S. What steroid supplementation is required for a patient with primary adrenal insufficiency undergoing a dental procedure? Dent Update. 2014;41(4):342-4. doi: 10.12968/denu.2014.41.4.342. PMID: 24930256.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/24930256/',
    ),
  ],
  'Triancinolona': [
    ResearchStudy(
      summary:
          'Ensaio clínico randomizado, duplo-cego e controlado por placebo em pacientes com líquen plano oral sintomático demonstrou que a pasta tópica de acetonido de triancinolona a 0,1% reduziu significativamente o escore clínico em 3 semanas frente ao veículo Orabase isolado, com eficácia comparável ao tacrolimo 0,1%.',
      reference:
          'Siponen M, Huuskonen L, Kallio-Pulkkinen S, Nieminen P, Salo T. Topical tacrolimus, triamcinolone acetonide, and placebo in oral lichen planus: a pilot randomized controlled trial. Oral Dis. 2017;23(5):660-8. doi: 10.1111/odi.12653. PMID: 28168769.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/28168769/',
    ),
    ResearchStudy(
      summary:
          'Revisão sistemática e metanálise de 25 ensaios clínicos randomizados (1.474 participantes) sobre estomatite aftosa recorrente menor evidenciou que o acetonido de triancinolona a 0,1% reduz o tamanho das úlceras e acelera a cicatrização frente a diversos agentes tópicos alternativos.',
      reference:
          'Al-Zaghruri AS, Al Moaleem MM, Alqutaibi AY, Abdulqader AA, Al-Kadasi BA, Noman NA, et al. Effectiveness of 0.1% triamcinolone acetonide compared with those of other therapies for minor recurrent aphthous stomatitis: a systematic review and meta-analysis of randomized controlled trials. BMC Oral Health. 2025;26(1):412. doi: 10.1186/s12903-025-07358-4. PMID: 41408255.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/41408255/',
    ),
  ],
};
