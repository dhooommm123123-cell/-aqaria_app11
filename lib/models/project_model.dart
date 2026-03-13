/// حالة المشروع في نظام المناقصات العكسية
enum ProjectStatus { open, inProgress, completed, cancelled }

/// حالة الموافقة الإدارية
enum ApprovalStatus { pending, approved, rejected }

/// Helper: parse date from various formats (ISO string, Firestore Timestamp, etc.)
DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  // Firestore Timestamp has toDate()
  if (value is Map && value['_seconds'] != null) {
    return DateTime.fromMillisecondsSinceEpoch(value['_seconds'] * 1000);
  }
  try {
    return (value as dynamic).toDate();
  } catch (_) {
    return null;
  }
}

class Project {
  final String id;
  final String clientId;
  final String title;
  final String description;

  // التصنيف والنوع
  final String category;
  final String propertyType;

  // المواصفات
  final double area;
  final int floors;
  final int bedrooms;
  final int bathrooms;
  final int livingRooms;

  // الموقع
  final String city;
  final String neighborhood;
  final double latitude;
  final double longitude;

  // الميزانية والجدول الزمني
  final double budgetMin;
  final double budgetMax;
  final String duration;
  final DateTime? startDate;

  // الخدمات الإضافية
  final bool needsArchitecturalDesign;
  final bool needsSupervision;
  final bool needsMaterials;
  final bool needsBuildingPermit;
  final bool needsSoilReport;

  // نوع التربة / المواد (خاص بالسعودية)
  final String? soilType;
  final String? requiredMaterials;

  // الصور والتواصل
  final List<String> images;
  final String? notes;
  final String ownerName;
  final String ownerPhone;
  final String contactMethod;

  // حالة المشروع (نظام المناقصات)
  final ProjectStatus status;
  final String? acceptedBidId;
  final String? acceptedAgentId;

  // حالة الموافقة الإدارية
  final ApprovalStatus approvalStatus;
  final String? rejectionReason;

  // عدد العروض
  final int bidsCount;

  // FCM Token للعميل
  final String? clientFcmToken;

  final DateTime createdAt;
  final DateTime? updatedAt;

  Project({
    required this.id,
    this.clientId = '',
    required this.title,
    required this.description,
    required this.category,
    required this.propertyType,
    required this.area,
    this.floors = 1,
    this.bedrooms = 0,
    this.bathrooms = 0,
    this.livingRooms = 0,
    required this.city,
    required this.neighborhood,
    this.latitude = 24.7136,
    this.longitude = 46.6753,
    required this.budgetMin,
    required this.budgetMax,
    required this.duration,
    this.startDate,
    this.needsArchitecturalDesign = false,
    this.needsSupervision = false,
    this.needsMaterials = false,
    this.needsBuildingPermit = false,
    this.needsSoilReport = false,
    this.soilType,
    this.requiredMaterials,
    required this.images,
    this.notes,
    required this.ownerName,
    required this.ownerPhone,
    required this.contactMethod,
    this.status = ProjectStatus.open,
    this.acceptedBidId,
    this.acceptedAgentId,
    this.approvalStatus = ApprovalStatus.pending,
    this.rejectionReason,
    this.bidsCount = 0,
    this.clientFcmToken,
    required this.createdAt,
    this.updatedAt,
  });

  // ===== Firestore Serialization =====

  Map<String, dynamic> toMap() {
    return {
      'clientId': clientId,
      'title': title,
      'description': description,
      'category': category,
      'propertyType': propertyType,
      'area': area,
      'floors': floors,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'livingRooms': livingRooms,
      'city': city,
      'neighborhood': neighborhood,
      'latitude': latitude,
      'longitude': longitude,
      'budgetMin': budgetMin,
      'budgetMax': budgetMax,
      'duration': duration,
      'startDate': startDate?.toIso8601String(),
      'needsArchitecturalDesign': needsArchitecturalDesign,
      'needsSupervision': needsSupervision,
      'needsMaterials': needsMaterials,
      'needsBuildingPermit': needsBuildingPermit,
      'needsSoilReport': needsSoilReport,
      'soilType': soilType,
      'requiredMaterials': requiredMaterials,
      'images': images,
      'notes': notes,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'contactMethod': contactMethod,
      'status': status.name,
      'acceptedBidId': acceptedBidId,
      'acceptedAgentId': acceptedAgentId,
      'approvalStatus': approvalStatus.name,
      'rejectionReason': rejectionReason,
      'bidsCount': bidsCount,
      'clientFcmToken': clientFcmToken,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Project.fromMap(String id, Map<String, dynamic> map) {
    return Project(
      id: id,
      clientId: map['clientId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      propertyType: map['propertyType'] ?? '',
      area: (map['area'] ?? 0).toDouble(),
      floors: map['floors'] ?? 1,
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      livingRooms: map['livingRooms'] ?? 0,
      city: map['city'] ?? '',
      neighborhood: map['neighborhood'] ?? '',
      latitude: (map['latitude'] ?? 24.7136).toDouble(),
      longitude: (map['longitude'] ?? 46.6753).toDouble(),
      budgetMin: (map['budgetMin'] ?? 0).toDouble(),
      budgetMax: (map['budgetMax'] ?? 0).toDouble(),
      duration: map['duration'] ?? '',
      startDate: _parseDate(map['startDate']),
      needsArchitecturalDesign: map['needsArchitecturalDesign'] ?? false,
      needsSupervision: map['needsSupervision'] ?? false,
      needsMaterials: map['needsMaterials'] ?? false,
      needsBuildingPermit: map['needsBuildingPermit'] ?? false,
      needsSoilReport: map['needsSoilReport'] ?? false,
      soilType: map['soilType'],
      requiredMaterials: map['requiredMaterials'],
      images: List<String>.from(map['images'] ?? []),
      notes: map['notes'],
      ownerName: map['ownerName'] ?? '',
      ownerPhone: map['ownerPhone'] ?? '',
      contactMethod: map['contactMethod'] ?? '',
      status: ProjectStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => ProjectStatus.open,
      ),
      acceptedBidId: map['acceptedBidId'],
      acceptedAgentId: map['acceptedAgentId'],
      approvalStatus: ApprovalStatus.values.firstWhere(
        (e) => e.name == map['approvalStatus'],
        orElse: () => ApprovalStatus.pending,
      ),
      rejectionReason: map['rejectionReason'],
      bidsCount: map['bidsCount'] ?? 0,
      clientFcmToken: map['clientFcmToken'],
      createdAt: _parseDate(map['createdAt']) ?? DateTime.now(),
      updatedAt: _parseDate(map['updatedAt']),
    );
  }

  // ===== Computed Properties =====

  String get budgetLabel {
    final minK = budgetMin >= 1000000
        ? '${(budgetMin / 1000000).toStringAsFixed(1)}م'
        : '${(budgetMin / 1000).toStringAsFixed(0)}ألف';
    final maxK = budgetMax >= 1000000
        ? '${(budgetMax / 1000000).toStringAsFixed(1)}م'
        : '${(budgetMax / 1000).toStringAsFixed(0)}ألف';
    return '$minK - $maxK ريال';
  }

  String get locationLabel => '$neighborhood، $city';

  String get statusLabel {
    switch (status) {
      case ProjectStatus.open:
        return 'مفتوح';
      case ProjectStatus.inProgress:
        return 'قيد التنفيذ';
      case ProjectStatus.completed:
        return 'مكتمل';
      case ProjectStatus.cancelled:
        return 'ملغي';
    }
  }

  bool get isOpen => status == ProjectStatus.open;
  bool get isInProgress => status == ProjectStatus.inProgress;

  List<String> get additionalServices {
    final services = <String>[];
    if (needsArchitecturalDesign) services.add('تصميم معماري');
    if (needsSupervision) services.add('إشراف هندسي');
    if (needsMaterials) services.add('توفير مواد البناء');
    if (needsBuildingPermit) services.add('رخصة البناء');
    if (needsSoilReport) services.add('فحص التربة');
    return services;
  }

  Project copyWith({
    ProjectStatus? status,
    ApprovalStatus? approvalStatus,
    String? rejectionReason,
    String? acceptedBidId,
    String? acceptedAgentId,
    int? bidsCount,
    DateTime? updatedAt,
  }) {
    return Project(
      id: id,
      clientId: clientId,
      title: title,
      description: description,
      category: category,
      propertyType: propertyType,
      area: area,
      floors: floors,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      livingRooms: livingRooms,
      city: city,
      neighborhood: neighborhood,
      latitude: latitude,
      longitude: longitude,
      budgetMin: budgetMin,
      budgetMax: budgetMax,
      duration: duration,
      startDate: startDate,
      needsArchitecturalDesign: needsArchitecturalDesign,
      needsSupervision: needsSupervision,
      needsMaterials: needsMaterials,
      needsBuildingPermit: needsBuildingPermit,
      needsSoilReport: needsSoilReport,
      soilType: soilType,
      requiredMaterials: requiredMaterials,
      images: images,
      notes: notes,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      contactMethod: contactMethod,
      status: status ?? this.status,
      acceptedBidId: acceptedBidId ?? this.acceptedBidId,
      acceptedAgentId: acceptedAgentId ?? this.acceptedAgentId,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      bidsCount: bidsCount ?? this.bidsCount,
      clientFcmToken: clientFcmToken,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
