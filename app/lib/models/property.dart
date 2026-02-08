class Property {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String propertyType;
  final String city;
  final String area;
  final String address;
  final int? bedrooms;
  final int? bathrooms;
  final double? size;
  final List<String> images;
  final List<String> features;
  final String ownerName;
  final String ownerPhone;
  final String? ownerEmail;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.propertyType,
    required this.city,
    required this.area,
    required this.address,
    this.bedrooms,
    this.bathrooms,
    this.size,
    required this.images,
    required this.features,
    required this.ownerName,
    required this.ownerPhone,
    this.ownerEmail,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      category: json['category'] ?? '',
      propertyType: json['propertyType'] ?? '',
      city: json['city'] ?? '',
      area: json['area'] ?? '',
      address: json['address'] ?? '',
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      size: json['size']?.toDouble(),
      images: List<String>.from(json['images'] ?? []),
      features: List<String>.from(json['features'] ?? []),
      ownerName: json['ownerName'] ?? '',
      ownerPhone: json['ownerPhone'] ?? '',
      ownerEmail: json['ownerEmail'],
    );
  }
}
