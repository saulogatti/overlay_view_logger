import 'package:material_ui/material_ui.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/domain/type_register.dart';

extension RegistryExtension on RegisterEntity {
  Color get color {
    return typeRegister.color;
  }

  String get formattedCreatedAt =>
      "${createdAt.day.toString().padLeft(2, '0')}/${createdAt.month.toString().padLeft(2, '0')}/${createdAt.year} ${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}:${createdAt.second.toString().padLeft(2, '0')}.${createdAt.millisecond.toString().padLeft(3, '0')}";
}

extension TypeRegisterExtension on TypeRegister {
  Color get color {
    switch (this) {
      case TypeRegister.debug:
        return Colors.green;
      case TypeRegister.info:
        return Colors.blue;
      case TypeRegister.warning:
        return Colors.orange;
      case TypeRegister.error:
        return Colors.red;
    }
  }

  String get nameUppercase => name.toUpperCase();
}
