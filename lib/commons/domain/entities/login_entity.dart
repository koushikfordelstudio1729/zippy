import 'package:frovo/commons/domain/entities/login_modes_entity.dart';
import 'package:frovo/commons/domain/entities/login_response_entity.dart';

import 'token_entity.dart';

class LoginEntity {
  final String? emailId;
  final String? password;
  final String? office365AccessToken;
  final String? googleAccessToken;
  final bool isFirstTimeLogin;
  final TokenEntity? token;
  final LoginModesEntity? loginModesEntity;
  final LoginResponseEntity? loginResponseEntity;

  LoginEntity({
    this.emailId,
    this.password,
    this.office365AccessToken,
    this.googleAccessToken,
    this.isFirstTimeLogin = false,
    this.token,
    this.loginResponseEntity,
    this.loginModesEntity,
  });

  LoginEntity copyWith({
    String? emailId,
    String? password,
    String? office365AccessToken,
    String? googleAccessToken,
    bool? isFirstTimeLogin,
    TokenEntity? token,
    LoginResponseEntity? loginResponseEntity,
    LoginModesEntity? loginModesEntity,
  }) {
    return LoginEntity(
      emailId: emailId ?? this.emailId,
      password: password ?? this.password,
      office365AccessToken: office365AccessToken ?? this.office365AccessToken,
      googleAccessToken: googleAccessToken ?? this.googleAccessToken,
      token: token ?? this.token,
      loginResponseEntity: loginResponseEntity ?? this.loginResponseEntity,
      loginModesEntity: loginModesEntity ?? this.loginModesEntity,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
    );
  }

  @override
  String toString() {
    return 'LoginEntity(emailId: $emailId, password: $password, office365AccessToken : $office365AccessToken, googleAccessToken: $googleAccessToken,  isFirsttimeLogin: $isFirstTimeLogin,  loginResponseEntity: $loginResponseEntity, tokenEntity: $token)';
  }

  Map<String, dynamic> toJson() {
    return {
      'emailId': emailId,
      'password': password,
      'office365AccessToken': office365AccessToken,
      'googleAccessToken': googleAccessToken,
      'isFirstTimeLogin': isFirstTimeLogin,
      'loginModes': loginModesEntity,
      'loginResponseEntity': loginResponseEntity,
      'token': token?.toJson()
    };
  }

  factory LoginEntity.fromJson(Map<String, dynamic> json) {
    return LoginEntity(
      emailId: json['emailId'],
      password: json['passsword'],
      office365AccessToken: json['office365AccessToken'],
      googleAccessToken: json['googleAccesstoken'],
      isFirstTimeLogin: json['isFirstTimeLogin'],
      loginModesEntity: json['loginModes'],
      loginResponseEntity: json['loginResponse'],
      token: TokenEntity.fromJson(json['token']),
    );
  }
}
