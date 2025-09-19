
import '../../domain/entities/user_entity.dart';

class UserModel {
  final String? permissionId;
  final int? subscriberId;
  final String? address;
  final String? signatureType;
  final String? adhocSignatureType;
  final String? city;
  final String? contactNumber;
  final String? department;
  final String? designation;
  final String? emailId;
  final String? endDate;
  final String? fullName;
  final String? state;
  final String? organization;
  final String? zipCode;
  final String? planName;
  final String? subscribedOn;
  final String? expiresOn;
  final int? noofUsers;
  final bool? isAdmin;
  final int? parentId;
  final int? userType;
  final bool? isHsmEnabled;
  final bool? azureKeyVaultEnabled;
  final String? timeZoneId;
  final bool? includeOrgNameinSig;
  final String? parentName;
  final String? parentEmail;
  final bool? isLocationEnabled;
  final bool? isPINRequired;
  final bool? iseSignaturePINSet;
  final bool? isPeruriSignEnabled;
  final String? profileImage;
  final bool? isCreateEnvelope;
  final String? companyStamp;
  final String? country;
  final bool isAKVEnrolled;
  final int akvCertificateCount;
  final int autoSaveInterval;
  final String initials;
  final bool? isEnvelope;
  final int? walletAmmount;
  final int? walletBalance;
  final int? envelopeConsumed;
  final int? noofEnvelopes;

  UserModel({
    this.permissionId,
    this.subscriberId,
    this.address,
    this.signatureType,
    this.adhocSignatureType,
    this.city,
    this.contactNumber,
    this.department,
    this.designation,
    this.emailId,
    this.endDate,
    this.fullName,
    this.state,
    this.organization,
    this.zipCode,
    this.planName,
    this.subscribedOn,
    this.expiresOn,
    this.noofUsers,
    this.isAdmin,
    this.parentId,
    this.userType,
    this.isHsmEnabled,
    this.azureKeyVaultEnabled,
    this.timeZoneId,
    this.includeOrgNameinSig,
    this.parentName,
    this.parentEmail,
    this.isLocationEnabled,
    this.isPINRequired,
    this.iseSignaturePINSet,
    this.isPeruriSignEnabled,
    this.profileImage,
    this.isCreateEnvelope,
    this.companyStamp,
    this.country,
    this.isAKVEnrolled = false,
    this.akvCertificateCount = 0,
    this.autoSaveInterval = 0,
    this.initials = '',
    this.walletAmmount = 0,
    this.walletBalance = 0,
    this.isEnvelope = false,
    this.envelopeConsumed = 0,
    this.noofEnvelopes = 0,
  });

  // Convert the Model to a Map (for local storage or POST requests)
  Map<String, dynamic> toJson() {
    return {
      'permissionId': permissionId,
      'subscriberId': subscriberId,
      'address': address,
      'signatureType': signatureType,
      'adhocSignatureType': adhocSignatureType,
      'city': city,
      'contactNumber': contactNumber,
      'department': department,
      'designation': designation,
      'emailId': emailId,
      'endDate': endDate,
      'fullName': fullName,
      'state': state,
      'organization': organization,
      'zipCode': zipCode,
      'planName': planName,
      'subscribedOn': subscribedOn,
      'expiresOn': expiresOn,
      'noofUsers': noofUsers,
      'isAdmin': isAdmin,
      'parentId': parentId,
      'userType': userType,
      'isHsmEnabled': isHsmEnabled,
      'azureKeyVaultEnabled': azureKeyVaultEnabled,
      'timeZoneId': timeZoneId,
      'includeOrgNameinSig': includeOrgNameinSig,
      'parentName': parentName,
      'parentEmail': parentEmail,
      'isLocationEnabled': isLocationEnabled,
      'isPINRequired': isPINRequired,
      'iseSignaturePINSet': iseSignaturePINSet,
      'isPeruriSignEnabled': isPeruriSignEnabled,
      'profileImage': profileImage,
      'isCreateEnvelope': isCreateEnvelope,
      'companyStamp': companyStamp,
      'country': country,
      'IsAKVEnrolled': isAKVEnrolled,
      'AkvCertificateCount': akvCertificateCount,
      'AutoSaveInterval': autoSaveInterval,
      'Initials': initials,
      'IsEnvelope': isEnvelope,
      'WalletAmmount': walletAmmount,
      'WalletBalance': walletBalance,
      'EnvelopeConsumed': envelopeConsumed,
      'NoofEnvelopes': noofEnvelopes,
    };
  }

  // Convert the response JSON to a UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    


    return UserModel(
      
    );
  }

  // Convert UserModel to UserEntity for business logic use
  UserEntity toEntity() {
    return UserEntity(
      subscriberId: subscriberId,
      name: fullName ?? emailId ?? '',
      email: emailId ?? '',
      password: '',
      // profileDetailsEntity: toProfileDetailsEntity(),
      permissionId: permissionId,
      isHsmEnabled: isHsmEnabled,
      isAzureKeyVaultEnabled: azureKeyVaultEnabled,
      isAdmin: isAdmin,
      parentId: parentId,
      isCreateEnvelope: isCreateEnvelope,
      
      isPINRequired: isPINRequired ?? false,
      iseSignaturePINSet: iseSignaturePINSet ?? false,
      isLocationEnabled: isLocationEnabled,
      isAKVEnrolled: isAKVEnrolled,
      akvCertificateCount: akvCertificateCount,
      autoSaveInterval: autoSaveInterval,
      initials: initials,
      envelopeConsumed: envelopeConsumed,
      noofEnvelopes: noofEnvelopes,
      planName: planName,
    );
  }

  UserModel copyWith({
    String? permissionId,
    int? subscriberId,
    String? address,
    String? signatureType,
    String? adhocSignatureType,
    String? city,
    String? contactNumber,
    String? department,
    String? designation,
    String? emailId,
    String? endDate,
    String? fullName,
    String? state,
    String? organization,
    String? zipCode,
    String? planName,
    String? subscribedOn,
    String? expiresOn,
    int? noofUsers,
    bool? isAdmin,
    int? parentId,
    int? userType,
    bool? isHsmEnabled,
    bool? azureKeyVaultEnabled,
    String? timeZoneId,
    bool? includeOrgNameinSig,
    String? parentName,
    String? parentEmail,
    bool? isLocationEnabled,
    bool? isPINRequired,
    bool? iseSignaturePINSet,
    bool? isPeruriSignEnabled,
    String? profileImage,
    bool? isCreateEnvelope,
    String? companyStamp,
    String? country,
    bool? isAKVEnrolled,
    int? akvCertificateCount,
    int? autoSaveInterval,
    String? initials,
    int? walletAmmount,
    int? walletBalance,
    bool? isEnvelope,
    int? envelopeConsumed,
    int? noofEnvelopes,
  }) {
    return UserModel(
      subscriberId: subscriberId ?? this.subscriberId,
      fullName: fullName ?? this.fullName,
      emailId: emailId ?? this.emailId,
      permissionId: permissionId ?? this.permissionId,
      address: address ?? this.address,
      signatureType: signatureType ?? this.signatureType,
      adhocSignatureType: adhocSignatureType ?? this.adhocSignatureType,
      city: city ?? this.city,
      contactNumber: contactNumber ?? this.contactNumber,
      department: department ?? this.department,
      designation: designation ?? this.designation,
      endDate: endDate ?? this.endDate,
      state: state ?? this.state,
      organization: organization ?? this.organization,
      zipCode: zipCode ?? this.zipCode,
      planName: planName ?? this.planName,
      subscribedOn: subscribedOn ?? this.subscribedOn,
      expiresOn: expiresOn ?? this.expiresOn,
      noofUsers: noofUsers ?? this.noofUsers,
      isAdmin: isAdmin ?? this.isAdmin,
      parentId: parentId ?? this.parentId,
      userType: userType ?? this.userType,
      isHsmEnabled: isHsmEnabled ?? this.isHsmEnabled,
      azureKeyVaultEnabled: azureKeyVaultEnabled ?? this.azureKeyVaultEnabled,
      timeZoneId: timeZoneId ?? this.timeZoneId,
      includeOrgNameinSig: includeOrgNameinSig ?? this.includeOrgNameinSig,
      parentName: parentName ?? this.parentName,
      parentEmail: parentEmail ?? this.parentEmail,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      isPINRequired: isPINRequired ?? this.isPINRequired,
      iseSignaturePINSet: iseSignaturePINSet ?? this.iseSignaturePINSet,
      isPeruriSignEnabled: isPeruriSignEnabled ?? this.isPeruriSignEnabled,
      profileImage: profileImage ?? this.profileImage,
      isCreateEnvelope: isCreateEnvelope ?? this.isCreateEnvelope,
      companyStamp: companyStamp ?? this.companyStamp,
      country: country ?? this.country,
      isAKVEnrolled: isAKVEnrolled ?? this.isAKVEnrolled,
      akvCertificateCount: akvCertificateCount ?? this.akvCertificateCount,
      autoSaveInterval: autoSaveInterval ?? this.autoSaveInterval,
      initials: initials ?? this.initials,
      walletAmmount: walletAmmount ?? this.walletAmmount,
      walletBalance: walletBalance ?? this.walletBalance,
      isEnvelope: isEnvelope ?? this.isEnvelope,
      envelopeConsumed: envelopeConsumed ?? this.envelopeConsumed,
      noofEnvelopes: noofEnvelopes ?? this.noofEnvelopes,
    );
  }

  @override
  String toString() {
    return 'UserModel('
        'permissionId: $permissionId, '
        'subscriberId: $subscriberId, '
        'address: $address, '
        'signatureType: $signatureType, '
        'adhocSignatureType: $adhocSignatureType, '
        'city: $city, '
        'contactNumber: $contactNumber, '
        'department: $department, '
        'designation: $designation, '
        'emailId: $emailId, '
        'endDate: $endDate, '
        'fullName: $fullName, '
        'state: $state, '
        'organization: $organization, '
        'zipCode: $zipCode, '
        'planName: $planName, '
        'subscribedOn: $subscribedOn, '
        'expiresOn: $expiresOn, '
        'noofUsers: $noofUsers, '
        'isAdmin: $isAdmin, '
        'parentId: $parentId, '
        'userType: $userType, '
        'isHsmEnabled: $isHsmEnabled, '
        'azureKeyVaultEnabled: $azureKeyVaultEnabled, '
        'timeZoneId: $timeZoneId, '
        'includeOrgNameinSig: $includeOrgNameinSig, '
        'parentName: $parentName, '
        'parentEmail: $parentEmail, '
        'isLocationEnabled: $isLocationEnabled, '
        'isPINRequired: $isPINRequired, '
        'iseSignaturePINSet: $iseSignaturePINSet, '
        'isPeruriSignEnabled: $isPeruriSignEnabled, '
        'profileImage: $profileImage, '
        'isCreateEnvelope: $isCreateEnvelope, '
        'companyStamp: $companyStamp, '
        'isAKVEnrolled: $isAKVEnrolled, '
        'akvCertificateCount: $akvCertificateCount, '
        'autoSaveInterval: $autoSaveInterval, '
        'initials: $initials, '
        'walletAmmount: $walletAmmount,'
        'walletBalance: $walletBalance,'
        'isEnvelope: $isEnvelope,'
        'envelopeConsumed: $envelopeConsumed,'
        'noofEnvelopes: $noofEnvelopes,'
        ')';
  }

  // ProfileDetailsEntity toProfileDetailsEntity() {
  //   return ProfileDetailsEntity(
  //     subscriberId: subscriberId.toString(),
  //     address: address,
  //     signatureType: signatureType,
  //     adhocSignatureType: adhocSignatureType,
  //     city: city,
  //     contactNumber: contactNumber,
  //     department: department,
  //     designation: designation,
  //     emailId: emailId,
  //     endDate: endDate,
  //     fullName: fullName,
  //     state: state,
  //     organization: organization,
  //     zipCode: zipCode,
  //     planName: planName,
  //     subscribedOn: subscribedOn,
  //     expiresOn: expiresOn,
  //     profileImage: profileImage ?? '',
  //     country: country,
  //     isAdmin: isAdmin ?? false,
  //     isCreateEnvelope: isCreateEnvelope ?? false,
  //     parentId: parentId ?? 0,
  //     noofUsers: noofUsers.toString() == '0' ? '1' : noofUsers.toString(),
  //     walletAmmount: walletAmmount ?? 0,
  //     walletBalance: walletBalance ?? 0,
  //     isEnvelope: isEnvelope ?? false,
  //   );
  // }
}
