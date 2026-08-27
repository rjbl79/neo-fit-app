import '../../auth/domain/user_model.dart';
import '../domain/body_measurement_model.dart';

class ProfileRepository {
  final List<BodyMeasurementModel> _mockMeasurements = [
    BodyMeasurementModel(
      id: 'm_1',
      userId: 'usr_mock_001',
      date: DateTime.now().subtract(const Duration(days: 30)),
      waistCm: 84.0,
      hipsCm: 98.0,
      armsCm: 34.5,
      chestCm: 102.0,
      thighsCm: 58.0,
    ),
    BodyMeasurementModel(
      id: 'm_2',
      userId: 'usr_mock_001',
      date: DateTime.now().subtract(const Duration(days: 15)),
      waistCm: 82.5,
      hipsCm: 97.0,
      armsCm: 35.2,
      chestCm: 103.0,
      thighsCm: 57.5,
    ),
    BodyMeasurementModel(
      id: 'm_3',
      userId: 'usr_mock_001',
      date: DateTime.now(),
      waistCm: 81.0,
      hipsCm: 96.0,
      armsCm: 36.0,
      chestCm: 104.5,
      thighsCm: 57.0,
    ),
  ];

  Future<List<BodyMeasurementModel>> getBodyMeasurements(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockMeasurements.where((m) => m.userId == userId || userId == 'usr_mock_001').toList();
  }

  Future<void> addBodyMeasurement(BodyMeasurementModel measurement) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _mockMeasurements.add(measurement);
  }

  Future<UserModel> updateUserProfile(UserModel updatedUser) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return updatedUser;
  }
}
