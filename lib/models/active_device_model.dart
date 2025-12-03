class ActiveDevice {
  final String deviceId;
  final String deviceType;
  final String osType;
  final String osVersion;
  final String pushToken;

  ActiveDevice({
    required this.deviceId,
    required this.deviceType,
    required this.osType,
    required this.osVersion,
    required this.pushToken,
  });

  Map<String, dynamic> toJson() => {
    "deviceId": deviceId,
    "deviceType": deviceType,
    "osType": osType,
    "osVersion": osVersion,
    "pushNotificationInfo": {
      "pushNotificationToken": pushToken,
    },
  };
}
