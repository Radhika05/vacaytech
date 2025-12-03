import 'active_device_model.dart';
import 'user_metadata_model.dart';

class LoginRequestModel {
  final ActiveDevice activeDevice;
  final UserMetadata userMetadata;

  LoginRequestModel({
    required this.activeDevice,
    required this.userMetadata,
  });

  Map<String, dynamic> toJson() => {
    "activeDevice": activeDevice.toJson(),
    "userMetadata": userMetadata.toJson(),
  };
}
