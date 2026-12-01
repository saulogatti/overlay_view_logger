// GENERATED CODE - DO NOT MODIFY BY HAND

// dart format width=100
// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'list_type_registers_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListTypeRegistersModel _$ListTypeRegistersModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ListTypeRegistersModel', json, ($checkedConvert) {
      final val = ListTypeRegistersModel(
        typeRegister: $checkedConvert(
          'typeRegister',
          (v) => $enumDecodeNullable(_$TypeRegisterEnumMap, v),
        ),
        listRegisters: $checkedConvert(
          'listRegisters',
          (v) => (v as List<dynamic>?)
              ?.map((e) => RegisterModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ListTypeRegistersModelToJson(ListTypeRegistersModel instance) =>
    <String, dynamic>{
      'listRegisters': instance.listRegisters.map((e) => e.toJson()).toList(),
      'typeRegister': _$TypeRegisterEnumMap[instance.typeRegister]!,
    };

const _$TypeRegisterEnumMap = {
  TypeRegister.debug: 'debug',
  TypeRegister.info: 'info',
  TypeRegister.warning: 'warning',
  TypeRegister.error: 'error',
};
