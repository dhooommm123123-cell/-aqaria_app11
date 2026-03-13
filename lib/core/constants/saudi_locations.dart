class SaudiCity {
  final String name;
  final double lat;
  final double lng;
  final List<SaudiDistrict> districts;

  const SaudiCity({
    required this.name,
    required this.lat,
    required this.lng,
    required this.districts,
  });
}

class SaudiDistrict {
  final String name;
  final double lat;
  final double lng;

  const SaudiDistrict({
    required this.name,
    required this.lat,
    required this.lng,
  });
}

class SaudiLocations {
  static const List<SaudiCity> cities = [
    // ===== الرياض =====
    SaudiCity(
      name: 'الرياض',
      lat: 24.7136,
      lng: 46.6753,
      districts: [
        SaudiDistrict(name: 'حي النخيل', lat: 24.7688, lng: 46.6340),
        SaudiDistrict(name: 'حي الملقا', lat: 24.7990, lng: 46.6140),
        SaudiDistrict(name: 'حي الياسمين', lat: 24.8205, lng: 46.6380),
        SaudiDistrict(name: 'حي العليا', lat: 24.6900, lng: 46.6850),
        SaudiDistrict(name: 'حي السليمانية', lat: 24.6950, lng: 46.6730),
        SaudiDistrict(name: 'حي الورود', lat: 24.7140, lng: 46.6620),
        SaudiDistrict(name: 'حي الصحافة', lat: 24.7930, lng: 46.6510),
        SaudiDistrict(name: 'حي الملك فهد', lat: 24.7330, lng: 46.6460),
        SaudiDistrict(name: 'حي الربيع', lat: 24.7850, lng: 46.6400),
        SaudiDistrict(name: 'حي النرجس', lat: 24.8420, lng: 46.6290),
        SaudiDistrict(name: 'حي العقيق', lat: 24.7580, lng: 46.6260),
        SaudiDistrict(name: 'حي الغدير', lat: 24.7560, lng: 46.6590),
        SaudiDistrict(name: 'حي المروج', lat: 24.7370, lng: 46.6540),
        SaudiDistrict(name: 'حي المصيف', lat: 24.7240, lng: 46.6470),
        SaudiDistrict(name: 'حي الروضة', lat: 24.6750, lng: 46.7230),
        SaudiDistrict(name: 'حي المنفوحة', lat: 24.6150, lng: 46.7140),
        SaudiDistrict(name: 'حي الشفا', lat: 24.5720, lng: 46.6840),
        SaudiDistrict(name: 'حي لبن', lat: 24.6090, lng: 46.5930),
        SaudiDistrict(name: 'حي طويق', lat: 24.6280, lng: 46.5760),
        SaudiDistrict(name: 'حي الحمراء', lat: 24.6620, lng: 46.7020),
        SaudiDistrict(name: 'حي السلي', lat: 24.5980, lng: 46.7660),
        SaudiDistrict(name: 'حي الخليج', lat: 24.6900, lng: 46.7580),
        SaudiDistrict(name: 'حي الازدهار', lat: 24.7120, lng: 46.7250),
        SaudiDistrict(name: 'حي الروابي', lat: 24.6800, lng: 46.7380),
        SaudiDistrict(name: 'حي قرطبة', lat: 24.7250, lng: 46.7810),
        SaudiDistrict(name: 'حي اليرموك', lat: 24.7340, lng: 46.7600),
        SaudiDistrict(name: 'حي الريان', lat: 24.7100, lng: 46.7500),
        SaudiDistrict(name: 'حي المونسية', lat: 24.7530, lng: 46.7870),
        SaudiDistrict(name: 'حي القدس', lat: 24.7460, lng: 46.7650),
        SaudiDistrict(name: 'حي النسيم', lat: 24.6850, lng: 46.7750),
      ],
    ),

    // ===== جدة =====
    SaudiCity(
      name: 'جدة',
      lat: 21.4858,
      lng: 39.1925,
      districts: [
        SaudiDistrict(name: 'حي الروضة', lat: 21.5340, lng: 39.1740),
        SaudiDistrict(name: 'حي الحمراء', lat: 21.5560, lng: 39.1370),
        SaudiDistrict(name: 'حي الزهراء', lat: 21.5420, lng: 39.1580),
        SaudiDistrict(name: 'حي الشاطئ', lat: 21.5810, lng: 39.1130),
        SaudiDistrict(name: 'حي الأندلس', lat: 21.5680, lng: 39.1260),
        SaudiDistrict(name: 'حي المرجان', lat: 21.5930, lng: 39.1040),
        SaudiDistrict(name: 'حي أبحر الشمالية', lat: 21.6420, lng: 39.0950),
        SaudiDistrict(name: 'حي أبحر الجنوبية', lat: 21.6080, lng: 39.0880),
        SaudiDistrict(name: 'حي البوادي', lat: 21.5180, lng: 39.1860),
        SaudiDistrict(name: 'حي السلامة', lat: 21.5480, lng: 39.1520),
        SaudiDistrict(name: 'حي النعيم', lat: 21.5320, lng: 39.1660),
        SaudiDistrict(name: 'حي المحمدية', lat: 21.5610, lng: 39.1480),
        SaudiDistrict(name: 'حي الصفا', lat: 21.5130, lng: 39.1950),
        SaudiDistrict(name: 'حي النزهة', lat: 21.5470, lng: 39.1620),
        SaudiDistrict(name: 'حي الفيصلية', lat: 21.4960, lng: 39.1780),
        SaudiDistrict(name: 'حي الرحاب', lat: 21.5230, lng: 39.1780),
        SaudiDistrict(name: 'حي الربوة', lat: 21.5100, lng: 39.2060),
        SaudiDistrict(name: 'حي بني مالك', lat: 21.4670, lng: 39.2210),
        SaudiDistrict(name: 'حي الكندرة', lat: 21.4920, lng: 39.1830),
        SaudiDistrict(name: 'حي البلد', lat: 21.4850, lng: 39.1860),
      ],
    ),

    // ===== مكة المكرمة =====
    SaudiCity(
      name: 'مكة المكرمة',
      lat: 21.3891,
      lng: 39.8579,
      districts: [
        SaudiDistrict(name: 'حي العزيزية', lat: 21.3770, lng: 39.8830),
        SaudiDistrict(name: 'حي الشوقية', lat: 21.4050, lng: 39.8270),
        SaudiDistrict(name: 'حي الرصيفة', lat: 21.4120, lng: 39.8650),
        SaudiDistrict(name: 'حي النسيم', lat: 21.4200, lng: 39.8420),
        SaudiDistrict(name: 'حي الزاهر', lat: 21.4080, lng: 39.8480),
        SaudiDistrict(name: 'حي الحمراء', lat: 21.3950, lng: 39.8700),
        SaudiDistrict(name: 'حي بطحاء قريش', lat: 21.3600, lng: 39.8780),
        SaudiDistrict(name: 'حي الكعكية', lat: 21.3820, lng: 39.8380),
        SaudiDistrict(name: 'حي الهجرة', lat: 21.4300, lng: 39.8100),
        SaudiDistrict(name: 'حي ولي العهد', lat: 21.4400, lng: 39.7980),
      ],
    ),

    // ===== المدينة المنورة =====
    SaudiCity(
      name: 'المدينة المنورة',
      lat: 24.4539,
      lng: 39.6142,
      districts: [
        SaudiDistrict(name: 'حي العزيزية', lat: 24.4280, lng: 39.6250),
        SaudiDistrict(name: 'حي الفيصلية', lat: 24.4690, lng: 39.5830),
        SaudiDistrict(name: 'حي قباء', lat: 24.4380, lng: 39.6120),
        SaudiDistrict(name: 'حي القبلتين', lat: 24.4620, lng: 39.5990),
        SaudiDistrict(name: 'حي المناخة', lat: 24.4650, lng: 39.6080),
        SaudiDistrict(name: 'حي العوالي', lat: 24.4150, lng: 39.6350),
        SaudiDistrict(name: 'حي الدفاع', lat: 24.4430, lng: 39.5740),
        SaudiDistrict(name: 'حي السلام', lat: 24.4850, lng: 39.5760),
        SaudiDistrict(name: 'حي الملك فهد', lat: 24.4580, lng: 39.5680),
        SaudiDistrict(name: 'حي بئر عثمان', lat: 24.4550, lng: 39.6200),
      ],
    ),

    // ===== الدمام =====
    SaudiCity(
      name: 'الدمام',
      lat: 26.3927,
      lng: 49.9777,
      districts: [
        SaudiDistrict(name: 'حي الشاطئ', lat: 26.4230, lng: 50.0720),
        SaudiDistrict(name: 'حي الفيصلية', lat: 26.4080, lng: 50.0380),
        SaudiDistrict(name: 'حي الروضة', lat: 26.4200, lng: 50.0530),
        SaudiDistrict(name: 'حي المريكبات', lat: 26.4060, lng: 50.0580),
        SaudiDistrict(name: 'حي الراكة', lat: 26.3680, lng: 50.0890),
        SaudiDistrict(name: 'حي الأمير محمد بن سعود', lat: 26.3780, lng: 50.0350),
        SaudiDistrict(name: 'حي العزيزية', lat: 26.3930, lng: 50.0150),
        SaudiDistrict(name: 'حي النزهة', lat: 26.4330, lng: 50.0480),
        SaudiDistrict(name: 'حي العنود', lat: 26.4150, lng: 50.0670),
        SaudiDistrict(name: 'حي الجلوية', lat: 26.3950, lng: 50.0460),
      ],
    ),

    // ===== الخبر =====
    SaudiCity(
      name: 'الخبر',
      lat: 26.2172,
      lng: 50.1971,
      districts: [
        SaudiDistrict(name: 'حي الكورنيش', lat: 26.2830, lng: 50.2090),
        SaudiDistrict(name: 'حي العقربية', lat: 26.2690, lng: 50.1930),
        SaudiDistrict(name: 'حي الثقبة', lat: 26.2540, lng: 50.2050),
        SaudiDistrict(name: 'حي الخبر الشمالية', lat: 26.3050, lng: 50.2120),
        SaudiDistrict(name: 'حي التحلية', lat: 26.2880, lng: 50.2030),
        SaudiDistrict(name: 'حي الحزام الأخضر', lat: 26.2450, lng: 50.2100),
        SaudiDistrict(name: 'حي الراكة', lat: 26.2350, lng: 50.2200),
        SaudiDistrict(name: 'حي البندرية', lat: 26.2200, lng: 50.2280),
        SaudiDistrict(name: 'حي اليرموك', lat: 26.2600, lng: 50.1780),
        SaudiDistrict(name: 'حي الخبر الجنوبية', lat: 26.1950, lng: 50.1850),
      ],
    ),

    // ===== الطائف =====
    SaudiCity(
      name: 'الطائف',
      lat: 21.2703,
      lng: 40.4159,
      districts: [
        SaudiDistrict(name: 'حي الشهداء', lat: 21.2780, lng: 40.3950),
        SaudiDistrict(name: 'حي الحلقة', lat: 21.2850, lng: 40.4080),
        SaudiDistrict(name: 'حي الفيصلية', lat: 21.2600, lng: 40.4250),
        SaudiDistrict(name: 'حي الريان', lat: 21.2520, lng: 40.4000),
        SaudiDistrict(name: 'حي نخب', lat: 21.2350, lng: 40.4350),
        SaudiDistrict(name: 'حي القيم', lat: 21.2930, lng: 40.3840),
        SaudiDistrict(name: 'حي السلامة', lat: 21.2680, lng: 40.4380),
        SaudiDistrict(name: 'حي الخالدية', lat: 21.2550, lng: 40.4150),
      ],
    ),

    // ===== تبوك =====
    SaudiCity(
      name: 'تبوك',
      lat: 28.3838,
      lng: 36.5550,
      districts: [
        SaudiDistrict(name: 'حي المروج', lat: 28.3920, lng: 36.5400),
        SaudiDistrict(name: 'حي الفيصلية', lat: 28.3780, lng: 36.5630),
        SaudiDistrict(name: 'حي الروضة', lat: 28.3850, lng: 36.5480),
        SaudiDistrict(name: 'حي الربوة', lat: 28.3960, lng: 36.5580),
        SaudiDistrict(name: 'حي السليمانية', lat: 28.3700, lng: 36.5520),
        SaudiDistrict(name: 'حي المصيف', lat: 28.4050, lng: 36.5350),
      ],
    ),

    // ===== أبها =====
    SaudiCity(
      name: 'أبها',
      lat: 18.2164,
      lng: 42.5053,
      districts: [
        SaudiDistrict(name: 'حي المنسك', lat: 18.2200, lng: 42.5100),
        SaudiDistrict(name: 'حي الخالدية', lat: 18.2280, lng: 42.4960),
        SaudiDistrict(name: 'حي الربوة', lat: 18.2100, lng: 42.5180),
        SaudiDistrict(name: 'حي الموظفين', lat: 18.2150, lng: 42.4880),
        SaudiDistrict(name: 'حي المفتاحة', lat: 18.2250, lng: 42.5050),
        SaudiDistrict(name: 'حي الضباب', lat: 18.2320, lng: 42.4920),
      ],
    ),

    // ===== بريدة =====
    SaudiCity(
      name: 'بريدة',
      lat: 26.3260,
      lng: 43.9750,
      districts: [
        SaudiDistrict(name: 'حي السالمية', lat: 26.3350, lng: 43.9620),
        SaudiDistrict(name: 'حي الريان', lat: 26.3420, lng: 43.9800),
        SaudiDistrict(name: 'حي الفيصلية', lat: 26.3180, lng: 43.9680),
        SaudiDistrict(name: 'حي النخيل', lat: 26.3280, lng: 43.9900),
        SaudiDistrict(name: 'حي الخليج', lat: 26.3150, lng: 43.9550),
        SaudiDistrict(name: 'حي الإسكان', lat: 26.3500, lng: 43.9650),
      ],
    ),

    // ===== خميس مشيط =====
    SaudiCity(
      name: 'خميس مشيط',
      lat: 18.3065,
      lng: 42.7298,
      districts: [
        SaudiDistrict(name: 'حي الراقي', lat: 18.3100, lng: 42.7350),
        SaudiDistrict(name: 'حي الموسى', lat: 18.3020, lng: 42.7200),
        SaudiDistrict(name: 'حي أم سرار', lat: 18.3150, lng: 42.7250),
        SaudiDistrict(name: 'حي النسيم', lat: 18.2980, lng: 42.7380),
        SaudiDistrict(name: 'حي الجامعة', lat: 18.3200, lng: 42.7150),
      ],
    ),

    // ===== حائل =====
    SaudiCity(
      name: 'حائل',
      lat: 27.5114,
      lng: 41.7208,
      districts: [
        SaudiDistrict(name: 'حي المنتزه', lat: 27.5200, lng: 41.7080),
        SaudiDistrict(name: 'حي الزبارة', lat: 27.5050, lng: 41.7280),
        SaudiDistrict(name: 'حي النقرة', lat: 27.5150, lng: 41.7150),
        SaudiDistrict(name: 'حي الخزامى', lat: 27.5280, lng: 41.7350),
        SaudiDistrict(name: 'حي البادية', lat: 27.4980, lng: 41.7120),
      ],
    ),

    // ===== نجران =====
    SaudiCity(
      name: 'نجران',
      lat: 17.4933,
      lng: 44.1277,
      districts: [
        SaudiDistrict(name: 'حي الفهد', lat: 17.5000, lng: 44.1200),
        SaudiDistrict(name: 'حي الفيصلية', lat: 17.4900, lng: 44.1350),
        SaudiDistrict(name: 'حي الضباط', lat: 17.4850, lng: 44.1180),
        SaudiDistrict(name: 'حي شرق الرتل', lat: 17.5050, lng: 44.1300),
        SaudiDistrict(name: 'حي الأمير مشعل', lat: 17.4780, lng: 44.1400),
      ],
    ),

    // ===== جازان =====
    SaudiCity(
      name: 'جازان',
      lat: 16.8892,
      lng: 42.5611,
      districts: [
        SaudiDistrict(name: 'حي الروضة', lat: 16.8950, lng: 42.5580),
        SaudiDistrict(name: 'حي الشاطئ', lat: 16.8820, lng: 42.5650),
        SaudiDistrict(name: 'حي المطار', lat: 16.9010, lng: 42.5430),
        SaudiDistrict(name: 'حي السويس', lat: 16.8870, lng: 42.5700),
        SaudiDistrict(name: 'حي المنطقة الصناعية', lat: 16.9080, lng: 42.5520),
      ],
    ),

    // ===== ينبع =====
    SaudiCity(
      name: 'ينبع',
      lat: 24.0895,
      lng: 38.0618,
      districts: [
        SaudiDistrict(name: 'حي السمو', lat: 24.0850, lng: 38.0580),
        SaudiDistrict(name: 'حي الجابرية', lat: 24.0920, lng: 38.0650),
        SaudiDistrict(name: 'حي الدانة', lat: 24.0780, lng: 38.0720),
        SaudiDistrict(name: 'حي العزيزية', lat: 24.0960, lng: 38.0530),
      ],
    ),
  ];
}
