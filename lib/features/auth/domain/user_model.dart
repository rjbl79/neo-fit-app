enum UserRole { user, trainer }

class UserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final UserRole role;
  final String? phoneNumber;
  final DateTime? birthDate;
  final double? currentWeight;
  final double? height;
  final String? sex;
  final String? photoUrl;
  final String? trainerId; // If student, assigned trainer ID
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.phoneNumber,
    this.birthDate,
    this.currentWeight,
    this.height,
    this.sex,
    this.photoUrl,
    this.trainerId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  String get fullName => '$firstName $lastName'.trim();

  int? get age {
    if (birthDate == null) return null;
    final today = DateTime.now();
    int age = today.year - birthDate!.year;
    if (today.month < birthDate!.month ||
        (today.month == birthDate!.month && today.day < birthDate!.day)) {
      age--;
    }
    return age;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'role': role.name,
      'phoneNumber': phoneNumber,
      'birthDate': birthDate?.toIso8601String(),
      'currentWeight': currentWeight,
      'height': height,
      'sex': sex,
      'photoUrl': photoUrl,
      'trainerId': trainerId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      id: docId,
      email: map['email'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      role: map['role'] == 'trainer' ? UserRole.trainer : UserRole.user,
      phoneNumber: map['phoneNumber'],
      birthDate: map['birthDate'] != null ? DateTime.parse(map['birthDate']) : null,
      currentWeight: (map['currentWeight'] as num?)?.toDouble(),
      height: (map['height'] as num?)?.toDouble(),
      sex: map['sex'],
      photoUrl: map['photoUrl'],
      trainerId: map['trainerId'],
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    UserRole? role,
    String? phoneNumber,
    DateTime? birthDate,
    double? currentWeight,
    double? height,
    String? sex,
    String? photoUrl,
    String? trainerId,
  }) {
    return UserModel(
      id: id,
      email: email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      birthDate: birthDate ?? this.birthDate,
      currentWeight: currentWeight ?? this.currentWeight,
      height: height ?? this.height,
      sex: sex ?? this.sex,
      photoUrl: photoUrl ?? this.photoUrl,
      trainerId: trainerId ?? this.trainerId,
      createdAt: createdAt,
    );
  }
}
