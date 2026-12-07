
import 'dart:typed_data';

class UserModel {
  final int? id;
  final String username;
  final String email;
  final String commercialName;
  final String commercialAccount;
  final Uint8List storeLicense;
  final String syncStatus;

  UserModel({
    this.id,
    required this.username,
    required this.email,
    required this.commercialName,
    required this.commercialAccount,
    required this.storeLicense,
    this.syncStatus = 'pending',
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int?,
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      commercialName: map['commercial_name'] ?? '',
      commercialAccount: map['commercial_account'] ?? '',
      storeLicense: map['store_license'] as Uint8List,
      syncStatus: map['sync_status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'commercial_name': commercialName,
      'commercial_account': commercialAccount,
      'store_license': storeLicense,
      'sync_status': syncStatus,
    };
  }
}
