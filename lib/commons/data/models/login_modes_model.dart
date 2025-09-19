import 'package:frovo/commons/domain/entities/login_authentication_entity.dart';
import 'package:frovo/commons/domain/entities/login_modes_entity.dart';

import 'login_authentication_model.dart';

class LoginModesModel {
  final int subscriberID;
  final String? name;
  final int parentID;
  final List<LoginAuthenticationModel> loginAuthentication;

  LoginModesModel({
    this.subscriberID = 0,
    this.name,
    this.parentID = 0,
    this.loginAuthentication = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'SubscriberID': subscriberID,
      'Name': name,
      'ParentID': parentID,
      'LoginAuthentication':
          loginAuthentication.map((auth) => auth.toJson()).toList(),
    };
  }

  factory LoginModesModel.fromJson(Map<String, dynamic> json) {
    var authList = json['LoginAuthentication'] as List;
    List<LoginAuthenticationModel> loginAuth;

    loginAuth = authList
        .map((item) =>
            LoginAuthenticationModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return LoginModesModel(
      subscriberID: json['SubscriberID'] as int,
      name: json['Name'] as String?,
      parentID: json['ParentID'] as int,
      loginAuthentication: loginAuth,
    
    );
  }

  List<LoginAuthenticationEntity> convertModelToEntity(
      List<LoginAuthenticationModel> loginAuthenticationModelList) {
    return loginAuthenticationModelList
        .map((model) => model.toEntity())
        .toList();
  }

  LoginModesEntity toEntity() {
    return LoginModesEntity(
      subscriberId: subscriberID.toString(),
      name: name,
      loginauthentication: convertModelToEntity(loginAuthentication),
    );
  }
}
