import 'package:equatable/equatable.dart';

class Customer extends Equatable {
  final int? id;
  final String fullName;
  final String mobileNo;
  final String email;
  final String address;
  final double latitude;
  final double longitude;
  final String geoAddress;
  final String? imagePath;
  final DateTime createdAt;

  const Customer({
    this.id,
    required this.fullName,
    required this.mobileNo,
    required this.email,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.geoAddress,
    this.imagePath,
    required this.createdAt,
  });

  Customer copyWith({
    int? id,
    String? fullName,
    String? mobileNo,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? geoAddress,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return Customer(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      mobileNo: mobileNo ?? this.mobileNo,
      email: email ?? this.email,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      geoAddress: geoAddress ?? this.geoAddress,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'mobileNo': mobileNo,
      'email': email,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'geoAddress': geoAddress,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id']?.toInt(),
      fullName: map['fullName'] ?? '',
      mobileNo: map['mobileNo'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      geoAddress: map['geoAddress'] ?? '',
      imagePath: map['imagePath'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  @override
  List<Object?> get props => [
        id,
        fullName,
        mobileNo,
        email,
        address,
        latitude,
        longitude,
        geoAddress,
        imagePath,
        createdAt,
      ];
}