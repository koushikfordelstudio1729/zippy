
class LoginResponse {
  bool isSuccess;
  List<String> messages;
  int errorCode;
  String? googleAccessToken;
  String? microsoftAccessToken;

  LoginResponse({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    this.googleAccessToken,
    this.microsoftAccessToken,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json, String? googleAccessToken, String? microsoftAccessToken) {
    return LoginResponse(
        isSuccess: json['IsSuccess'],
        
        messages: (json['Messages'] as List<dynamic>)
            .map((m) => m.toString())
            .toList(),
        errorCode: json['ErrorCode'],
        googleAccessToken: googleAccessToken,
        microsoftAccessToken: microsoftAccessToken);
  }

  @override
  String toString() {
    return 'LoginResponse{isSuccess: $isSuccess, messages: $messages,  errorCode: $errorCode}';
  }
}
