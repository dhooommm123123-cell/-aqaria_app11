/// نموذج المزاد العقاري
enum AuctionStatus { live, upcoming, ended }

class AuctionItem {
  final String id;
  final String title;
  final String description;
  final String type; // فيلا، شقة، أرض، عمارة، محل تجاري، مستودع
  final String category; // عقارات، سيارات، خدمات
  final double startingPrice;
  final double currentBid;
  final String priceLabel;
  final String location;
  final double area;
  final int bedrooms;
  final int bathrooms;
  final List<String> images;
  final int biddersCount;
  final DateTime endTime;
  final AuctionStatus status;
  final bool isHotDeal;
  final String companyName;
  final String companyLogo;

  AuctionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.category = 'عقارات',
    required this.startingPrice,
    required this.currentBid,
    required this.priceLabel,
    required this.location,
    required this.area,
    this.bedrooms = 0,
    this.bathrooms = 0,
    required this.images,
    required this.biddersCount,
    required this.endTime,
    this.status = AuctionStatus.live,
    this.isHotDeal = false,
    this.companyName = '',
    this.companyLogo = '',
  });
}

class AuctionDummyData {
  static List<AuctionItem> get auctions => [
    AuctionItem(
      id: 'auc1',
      title: 'فيلا فاخرة في حي النرجس',
      description:
          'فيلا مودرن بمساحة 450 متر مربع، تشطيلات سوبر لوكس مع مسبح خاص.',
      type: 'فيلا',
      category: 'عقارات',
      startingPrice: 2000000,
      currentBid: 2450000,
      priceLabel: '2,450,000 ر.س',
      location: 'حي النرجس، الرياض',
      area: 450,
      bedrooms: 5,
      bathrooms: 4,
      images: [
        'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
      ],
      biddersCount: 18,
      endTime: DateTime.now().add(
        const Duration(hours: 2, minutes: 45, seconds: 12),
      ),
      status: AuctionStatus.live,
      isHotDeal: true,
      companyName: 'شركة الراجحي العقارية',
      companyLogo:
          'https://ui-avatars.com/api/?name=الراجحي&background=1565C0&color=fff&size=128&font-size=0.4',
    ),
    AuctionItem(
      id: 'auc2',
      title: 'شقة عصرية في حي الملقا',
      description: 'شقة 3 غرف نوم بتشطيب فاخر، قريبة من جميع الخدمات والمرافق.',
      type: 'شقة',
      category: 'عقارات',
      startingPrice: 600000,
      currentBid: 780000,
      priceLabel: '780,000 ر.س',
      location: 'حي الملقا، الرياض',
      area: 180,
      bedrooms: 3,
      bathrooms: 2,
      images: [
        'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
      ],
      biddersCount: 12,
      endTime: DateTime.now().add(const Duration(hours: 5, minutes: 20)),
      status: AuctionStatus.live,
      isHotDeal: false,
      companyName: 'مجموعة بن لادن',
      companyLogo:
          'https://ui-avatars.com/api/?name=بن+لادن&background=2E7D32&color=fff&size=128&font-size=0.4',
    ),
    AuctionItem(
      id: 'auc3',
      title: 'أرض سكنية في حي الياسمين',
      description:
          'أرض سكنية بمساحة 625 متر مربع، على شارعين، مناسبة لبناء فيلا.',
      type: 'أرض',
      category: 'عقارات',
      startingPrice: 900000,
      currentBid: 1150000,
      priceLabel: '1,150,000 ر.س',
      location: 'حي الياسمين، الرياض',
      area: 625,
      bedrooms: 0,
      bathrooms: 0,
      images: [
        'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=800',
        'https://images.unsplash.com/photo-1628624747186-a941c476b7ef?w=800',
      ],
      biddersCount: 25,
      endTime: DateTime.now().add(const Duration(hours: 1, minutes: 10)),
      status: AuctionStatus.live,
      isHotDeal: true,
      companyName: 'شركة دار الأركان',
      companyLogo:
          'https://ui-avatars.com/api/?name=دار+الأركان&background=C62828&color=fff&size=128&font-size=0.33',
    ),
    AuctionItem(
      id: 'auc4',
      title: 'عمارة سكنية في حي العليا',
      description: 'عمارة 6 شقق، دخل سنوي ممتاز، موقع استراتيجي.',
      type: 'عمارة',
      category: 'عقارات',
      startingPrice: 4000000,
      currentBid: 4800000,
      priceLabel: '4,800,000 ر.س',
      location: 'حي العليا، الرياض',
      area: 900,
      bedrooms: 12,
      bathrooms: 8,
      images: [
        'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',
        'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
      ],
      biddersCount: 8,
      endTime: DateTime.now().add(const Duration(days: 1, hours: 6)),
      status: AuctionStatus.live,
      isHotDeal: false,
      companyName: 'شركة إعمار العقارية',
      companyLogo:
          'https://ui-avatars.com/api/?name=إعمار&background=6A1B9A&color=fff&size=128&font-size=0.4',
    ),
    AuctionItem(
      id: 'auc5',
      title: 'محل تجاري على طريق الملك فهد',
      description: 'محل تجاري 120 متر مربع بموقع مميز على الشارع الرئيسي.',
      type: 'محل تجاري',
      category: 'عقارات',
      startingPrice: 350000,
      currentBid: 420000,
      priceLabel: '420,000 ر.س',
      location: 'طريق الملك فهد، الرياض',
      area: 120,
      bedrooms: 0,
      bathrooms: 1,
      images: [
        'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
      ],
      biddersCount: 15,
      endTime: DateTime.now().add(const Duration(hours: 8)),
      status: AuctionStatus.live,
      isHotDeal: false,
      companyName: 'مؤسسة الحكير',
      companyLogo:
          'https://ui-avatars.com/api/?name=الحكير&background=E65100&color=fff&size=128&font-size=0.4',
    ),
    AuctionItem(
      id: 'auc6',
      title: 'مستودع كبير في المنطقة الصناعية',
      description: 'مستودع بمساحة 2000 متر مربع، مناسب للتخزين والتوزيع.',
      type: 'مستودع',
      category: 'عقارات',
      startingPrice: 1500000,
      currentBid: 1750000,
      priceLabel: '1,750,000 ر.س',
      location: 'المنطقة الصناعية، الرياض',
      area: 2000,
      bedrooms: 0,
      bathrooms: 2,
      images: [
        'https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?w=800',
      ],
      biddersCount: 6,
      endTime: DateTime.now().add(const Duration(days: 2)),
      status: AuctionStatus.upcoming,
      isHotDeal: false,
      companyName: 'شركة المراعي العقارية',
      companyLogo:
          'https://ui-avatars.com/api/?name=المراعي&background=00695C&color=fff&size=128&font-size=0.33',
    ),
    AuctionItem(
      id: 'auc7',
      title: 'فيلا راقية في حي الرائد',
      description: 'فيلا فاخرة بتصميم معماري حديث ومساحات داخلية واسعة.',
      type: 'فيلا',
      category: 'عقارات',
      startingPrice: 3200000,
      currentBid: 3200000,
      priceLabel: '3,200,000 ر.س',
      location: 'حي الرائد، الرياض',
      area: 550,
      bedrooms: 6,
      bathrooms: 5,
      images: [
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
      ],
      biddersCount: 0,
      endTime: DateTime.now().add(const Duration(days: 3)),
      status: AuctionStatus.upcoming,
      isHotDeal: false,
      companyName: 'شركة جبل عمر',
      companyLogo:
          'https://ui-avatars.com/api/?name=جبل+عمر&background=37474F&color=fff&size=128&font-size=0.4',
    ),
  ];
}
