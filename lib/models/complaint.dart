class Complaint {
  final String complaintId;
  final String? userGoogleId;
  final String? userEmail;
  final String? userName;
  final String? source;
  final String category;
  final String description;
  final double latitude;
  final double longitude;
  final String? address;
  final String? s3Key;
  final String status;
  final String verificationStatus;
  final String? imageUrl;
  final String? createdAt;
  final String? updatedAt;

  Complaint({
    required this.complaintId,
    this.userGoogleId,
    this.userEmail,
    this.userName,
    this.source,
    required this.category,
    required this.description,
    required this.latitude,
    required this.longitude,
    this.address,
    this.s3Key,
    required this.status,
    required this.verificationStatus,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      complaintId: json['complaint_id'] ?? '',
      userGoogleId: json['user_google_id'],
      userEmail: json['user_email'],
      userName: json['user_name'],
      source: json['source'],
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      address: json['address'],
      s3Key: json['s3_key'],
      status: json['status'] ?? 'submitted',
      verificationStatus: json['verification_status'] ?? 'pending',
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
