class UserMetadata {
  final String emailId;
  final String firstName;
  final String lastName;
  final String middleName;
  final String currencyISOCode;
  final dynamic homeLocation;
  final String locale;
  final String userFbID;

  UserMetadata({
    required this.emailId,
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.currencyISOCode,
    required this.homeLocation,
    required this.locale,
    required this.userFbID,
  });

  Map<String, dynamic> toJson() => {
    "currencyISOCode": currencyISOCode,
    "emailId": emailId,
    "firstName": firstName,
    "homeLocation": homeLocation,
    "lastName": lastName,
    "locale": locale,
    "middleName": middleName,
    "userFbID": userFbID,
  };
}
