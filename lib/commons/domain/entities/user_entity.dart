import 'package:frovo/commons/constants/enums.dart';
import 'package:frovo/commons/domain/entities/token_entity.dart';
import 'package:flutter/material.dart';

class UserEntity {
  final int? subscriberId;
  final String? name;
  final String? email;
  final String? password;
  final String? userImage;
  final bool? isCreateEnvelope;
  final bool? isAdmin;
  final int? parentId;
  final bool? isFirstTimeLogin;
  final TokenEntity? token;
  final bool? isBiometricEnable;
  final String? permissionId;
  final bool? isHsmEnabled;
  final bool? isAzureKeyVaultEnabled;
  final bool isPINRequired;
  final bool iseSignaturePINSet;
  final bool? isLocationEnabled;
  final bool isAKVEnrolled;
  final int akvCertificateCount;
  final int autoSaveInterval;
  final String initials;
  final int? envelopeConsumed;
  final int? noofEnvelopes;
  final String? planName;

  const UserEntity({
    this.subscriberId,
    this.name = '',
    this.email = '',
    this.password = '',
    this.userImage,
    this.isFirstTimeLogin = false,
    this.token,
    this.isBiometricEnable = false,
    this.permissionId,
    this.isHsmEnabled = false,
    this.isAzureKeyVaultEnabled = false,
    this.isCreateEnvelope = false,
    this.isAdmin = false,
    this.parentId = -1,
    this.isPINRequired = false,
    this.iseSignaturePINSet = false,
    this.isLocationEnabled = false,
    this.isAKVEnrolled = false,
    this.akvCertificateCount = 0,
    this.autoSaveInterval = 0,
    this.initials = '',
    this.envelopeConsumed = 0,
    this.noofEnvelopes = 0,
    this.planName,
  });

  UserEntity copyWith({
    int? subscriberId,
    String? name,
    String? email,
    String? password,
    String? userImage,
    bool? isFirstTimeLogin,
    TokenEntity? token,
    ParticipantRole? role,
    bool? isExternal,
    String? partyConstitution,
    String? mobile,
    String? docType,
    String? panNumber,
    String? dateOfBirth,
    Color? backgroundColor,
    Color? borderColor,
    String? emailIdPreference,
    String? permissionId,
    bool? isHsmEnabled,
    bool? isAzureKeyVaultEnabled,
    bool? isBiometricEnable,
    bool? isCreateEnvelope,
    bool? isAdmin,
    int? parentId,
    bool? isPINRequired,
    bool? iseSignaturePINSet,
    bool? isLocationEnabled,
    bool? isAKVEnrolled,
    int? akvCertificateCount,
    int? autoSaveInterval,
    String? initials,
    int? envelopeConsumed,
    int? noofEnvelopes,
    String? planName,
  }) {
    return UserEntity(
      subscriberId: subscriberId ?? this.subscriberId,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      userImage: userImage ?? this.userImage,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      token: token ?? this.token,
      isBiometricEnable: isBiometricEnable ?? this.isBiometricEnable,
      permissionId: permissionId ?? this.permissionId,
      isHsmEnabled: isHsmEnabled ?? this.isHsmEnabled,
      parentId: parentId ?? this.parentId,
      isCreateEnvelope: isCreateEnvelope ?? this.isCreateEnvelope,
      isAdmin: isAdmin ?? this.isAdmin,
      isPINRequired: isPINRequired ?? this.isPINRequired,
      iseSignaturePINSet: iseSignaturePINSet ?? this.iseSignaturePINSet,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      isAKVEnrolled: isAKVEnrolled ?? this.isAKVEnrolled,
      akvCertificateCount: akvCertificateCount ?? this.akvCertificateCount,
      autoSaveInterval: autoSaveInterval ?? this.autoSaveInterval,
      initials: initials ?? this.initials,
      envelopeConsumed: envelopeConsumed ?? this.envelopeConsumed,
      noofEnvelopes: noofEnvelopes ?? this.noofEnvelopes,
      planName: planName ?? this.planName,
    );
  }

  @override
  String toString() {
    return 'UserEntity(subscriberId: $subscriberId, name: $name, email: $email, password: $password, isFirstTimeLogin: $isFirstTimeLogin,  token: $token,biometricEnabled:$isBiometricEnable, permissionId: $permissionId, isAdmin: $isAdmin, parentId: $parentId, isCreateEnvelope: $isCreateEnvelope, isAKVEnrolled: $isAKVEnrolled, akvCertificateCount: $akvCertificateCount, autoSaveInterval: $autoSaveInterval, initials: $initials, envelopeConsumed: $envelopeConsumed, noofEnvelopes: $noofEnvelopes)';
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'subscriberId': subscriberId,
      'name': name,
      'email': email,
      'password': password,
      'userImage': userImage,
      'isFirstTimeLogin': isFirstTimeLogin,
      'token': token?.toJson(),
      'isBiometricEnable': isBiometricEnable,
      'permissionId': permissionId,
      'isHSMEnabled': isHsmEnabled,
      'AzureKeyVaultEnabled': isAzureKeyVaultEnabled,
      'isCreateEnvelope': isCreateEnvelope,
      'parentId': parentId,
      'isAdmin': isAdmin,
      'isLocationEnabled': isLocationEnabled,
      'isAKVEnrolled': isAKVEnrolled,
      'akvCertificateCount': akvCertificateCount,
      'autoSaveInterval': autoSaveInterval,
      'initials': initials,
      'envelopeConsumed': envelopeConsumed,
      'noofEnvelopes': noofEnvelopes,
      'planName': planName,
    };
  }
}
