// حالة الإعلان: معلق، موافق، مرفوض
enum AdStatus { pending, approved, rejected }

class Property {
  final String id;
  final String title;
  final String description;
  final String type; // شقة، فيلا، عمارة، أرض
  final String listingType; // للبيع، للإيجار
  final double price;
  final String priceLabel;
  final String location;
  final String city;
  final String neighborhood;
  final double latitude;
  final double longitude;
  final double area;
  final int bedrooms;
  final int bathrooms;
  final int livingRooms;
  final List<String> images;
  final String? videoUrl;
  final String? virtualTourUrl;
  final String agentId;
  final String agentName;
  final String agentPhone;
  final String agentAvatar;
  final bool isVerified;
  final bool isFeatured;
  final DateTime createdAt;
  final Map<String, dynamic>? extras;
  AdStatus adStatus;
  String? rejectionReason;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.listingType,
    required this.price,
    required this.priceLabel,
    required this.location,
    required this.city,
    required this.neighborhood,
    this.latitude = 24.7136,
    this.longitude = 46.6753,
    required this.area,
    required this.bedrooms,
    required this.bathrooms,
    this.livingRooms = 1,
    required this.images,
    this.videoUrl,
    this.virtualTourUrl,
    required this.agentId,
    required this.agentName,
    required this.agentPhone,
    this.agentAvatar = '',
    this.isVerified = false,
    this.isFeatured = false,
    required this.createdAt,
    this.extras,
    this.adStatus = AdStatus.approved,
    this.rejectionReason,
  });

  Property copyWith({
    AdStatus? adStatus,
    String? rejectionReason,
  }) {
    return Property(
      id: id,
      title: title,
      description: description,
      type: type,
      listingType: listingType,
      price: price,
      priceLabel: priceLabel,
      location: location,
      city: city,
      neighborhood: neighborhood,
      latitude: latitude,
      longitude: longitude,
      area: area,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      livingRooms: livingRooms,
      images: images,
      videoUrl: videoUrl,
      virtualTourUrl: virtualTourUrl,
      agentId: agentId,
      agentName: agentName,
      agentPhone: agentPhone,
      agentAvatar: agentAvatar,
      isVerified: isVerified,
      isFeatured: isFeatured,
      createdAt: createdAt,
      extras: extras,
      adStatus: adStatus ?? this.adStatus,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}
