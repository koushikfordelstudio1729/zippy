import 'package:frovo/commons/domain/entities/login_authentication_entity.dart';

class LoginModesEntity {
  final String? subscriberId;
  final String? name;
  final List<LoginAuthenticationEntity>? loginauthentication;

  LoginModesEntity({
    this.subscriberId,
    this.name,
    this.loginauthentication,
  });

  @override
  String toString() {
    return 'LoginModesEntity(subscriberId: $subscriberId, name: $name, loginauthentication: $loginauthentication,)';
  }

  LoginModesEntity copyWith({
    String? subscriberId,
    String? name,
    List<LoginAuthenticationEntity>? loginauthentication,
  }) {
    return LoginModesEntity(
      subscriberId: subscriberId ?? this.subscriberId,
      name: name ?? this.name,
      loginauthentication: loginauthentication ?? this.loginauthentication,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriberId': subscriberId,
      'name': name,
      'loginAuthentication': loginauthentication,
    };
  }

  factory LoginModesEntity.fromJson(Map<String, dynamic> json) {
    return LoginModesEntity(
      subscriberId: json['subscriberId'],
      name: json['name'],
      loginauthentication: json['loginAuthentication'],
    );
  }
}
