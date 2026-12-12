// GENERATED CODE - DO NOT MODIFY BY HAND

// dart format width=100
// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'register_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterModel _$RegisterModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterModel', json, ($checkedConvert) {
      final val = RegisterModel(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        tag: $checkedConvert('tag', (v) => v as String),
        typeObject: $checkedConvert('typeObject', (v) => v as String),
        typeRegister: $checkedConvert(
          'typeRegister',
          (v) => $enumDecode(_$TypeRegisterEnumMap, v),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RegisterModelToJson(RegisterModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'tag': instance.tag,
      'typeObject': instance.typeObject,
      'typeRegister': _$TypeRegisterEnumMap[instance.typeRegister]!,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$TypeRegisterEnumMap = {
  TypeRegister.debug: 'debug',
  TypeRegister.info: 'info',
  TypeRegister.warning: 'warning',
  TypeRegister.error: 'error',
};
