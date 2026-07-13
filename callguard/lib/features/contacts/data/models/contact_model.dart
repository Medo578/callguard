import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/contacts/domain/entities/contact_entity.dart';

part 'contact_model.freezed.dart';
part 'contact_model.g.dart';

@freezed
class ContactModel with _$ContactModel {
  const factory ContactModel({
    required String id,
    required String name,
    required String normalizedPhoneNumber,
    String? photoUrl,
    @Default(false) bool isSynced,
    required DateTime lastUpdated,
  }) = _ContactModel;

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);

  factory ContactModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ContactModel.fromJson(data);
  }

  factory ContactModel.fromEntity(ContactEntity entity) {
    return ContactModel(
      id: entity.id,
      name: entity.name,
      normalizedPhoneNumber: entity.normalizedPhoneNumber,
      photoUrl: entity.photoUrl,
      isSynced: entity.isSynced,
      lastUpdated: entity.lastUpdated,
    );
  }
}

extension ContactModelExtensions on ContactModel {
  Map<String, dynamic> toFirestore() {
    return toJson();
  }

  ContactEntity toEntity() {
    return ContactEntity(
      id: id,
      name: name,
      normalizedPhoneNumber: normalizedPhoneNumber,
      photoUrl: photoUrl,
      isSynced: isSynced,
      lastUpdated: lastUpdated,
    );
  }
}
