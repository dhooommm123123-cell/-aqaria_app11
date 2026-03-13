/// حالة العرض: معلق، مقبول، مرفوض
enum BidStatus { pending, accepted, rejected }

/// Helper: parse date flexibly
DateTime? _parseBidDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  try {
    return (value as dynamic).toDate();
  } catch (_) {
    return null;
  }
}

/// نموذج العرض/المناقصة - يُحفظ في sub-collection تحت المشروع
/// projects/{projectId}/bids/{bidId}
class Bid {
  final String id;
  final String projectId;
  final String agentId;
  final String agentName;
  final String agentPhone;
  final String specialty;
  final String companyName;
  final double priceOffer;
  final String executionTime;
  final String coverLetter;
  final double rating;
  final int completedProjects;
  final int yearsExperience;
  final String? portfolioImage;
  final BidStatus status;
  final String? agentFcmToken;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Bid({
    required this.id,
    required this.projectId,
    this.agentId = '',
    required this.agentName,
    required this.agentPhone,
    required this.specialty,
    required this.companyName,
    required this.priceOffer,
    required this.executionTime,
    required this.coverLetter,
    this.rating = 0.0,
    this.completedProjects = 0,
    this.yearsExperience = 0,
    this.portfolioImage,
    this.status = BidStatus.pending,
    this.agentFcmToken,
    required this.createdAt,
    this.updatedAt,
  });

  // ===== Serialization =====

  Map<String, dynamic> toMap() {
    return {
      'projectId': projectId,
      'agentId': agentId,
      'agentName': agentName,
      'agentPhone': agentPhone,
      'specialty': specialty,
      'companyName': companyName,
      'priceOffer': priceOffer,
      'executionTime': executionTime,
      'coverLetter': coverLetter,
      'rating': rating,
      'completedProjects': completedProjects,
      'yearsExperience': yearsExperience,
      'portfolioImage': portfolioImage,
      'status': status.name,
      'agentFcmToken': agentFcmToken,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Bid.fromMap(String id, Map<String, dynamic> map) {
    return Bid(
      id: id,
      projectId: map['projectId'] ?? '',
      agentId: map['agentId'] ?? '',
      agentName: map['agentName'] ?? '',
      agentPhone: map['agentPhone'] ?? '',
      specialty: map['specialty'] ?? '',
      companyName: map['companyName'] ?? '',
      priceOffer: (map['priceOffer'] ?? 0).toDouble(),
      executionTime: map['executionTime'] ?? '',
      coverLetter: map['coverLetter'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      completedProjects: map['completedProjects'] ?? 0,
      yearsExperience: map['yearsExperience'] ?? 0,
      portfolioImage: map['portfolioImage'],
      status: BidStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => BidStatus.pending,
      ),
      agentFcmToken: map['agentFcmToken'],
      createdAt: _parseBidDate(map['createdAt']) ?? DateTime.now(),
      updatedAt: _parseBidDate(map['updatedAt']),
    );
  }

  // ===== Computed Properties =====

  String get priceLabel {
    if (priceOffer >= 1000000) {
      return '${(priceOffer / 1000000).toStringAsFixed(priceOffer % 1000000 == 0 ? 0 : 1)} مليون ريال';
    }
    if (priceOffer >= 1000) {
      return '${(priceOffer / 1000).toStringAsFixed(priceOffer % 1000 == 0 ? 0 : 1)} ألف ريال';
    }
    return '${priceOffer.toStringAsFixed(0)} ريال';
  }

  bool get isPending => status == BidStatus.pending;
  bool get isAccepted => status == BidStatus.accepted;
  bool get isRejected => status == BidStatus.rejected;

  Bid copyWith({BidStatus? status, DateTime? updatedAt}) {
    return Bid(
      id: id,
      projectId: projectId,
      agentId: agentId,
      agentName: agentName,
      agentPhone: agentPhone,
      specialty: specialty,
      companyName: companyName,
      priceOffer: priceOffer,
      executionTime: executionTime,
      coverLetter: coverLetter,
      rating: rating,
      completedProjects: completedProjects,
      yearsExperience: yearsExperience,
      portfolioImage: portfolioImage,
      status: status ?? this.status,
      agentFcmToken: agentFcmToken,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
