import 'dart:convert';
import 'dart:io';

import 'package:overlay_view_logger/src/data/datasource/helpers/disk_storage.dart';
import 'package:overlay_view_logger/src/data/datasource/register_datasource_provider.dart';
import 'package:overlay_view_logger/src/data/models/list_type_registers_model.dart';
import 'package:overlay_view_logger/src/domain/type_register.dart';
import 'package:share_plus/share_plus.dart';

/// Fonte de dados que persiste registros em arquivos JSON no disco.
///
/// Esta implementação utiliza [DiskStorage] para serializar/deserializar os
/// dados e delega o formato ao [ListTypeRegistersModel].
final class JsonObjectDataSource implements RegisterDataSourceProvider {
  const new();

  String get _directoryPath => '${Directory.current.path}${Platform.pathSeparator}registers';
  String get _fileName => 'registers_';

  @override
  /// Obtém os registros persistidos para o [typeRegister] informado.
  ///
  /// Parâmetros:
  /// - `typeRegister`: tipo de registro a ser carregado.
  ///
  /// Retorna:
  /// Uma [ListTypeRegistersModel] com os registros do tipo. Quando o arquivo
  /// não existir, retorna uma instância equivalente com lista vazia.
  Future<ListTypeRegistersModel> getData(TypeRegister typeRegister) async {
    final String? registers = await DiskStorage.readString(
      directoryPath: _getDirectoryPath(typeRegister),
      fileName: _getFileName(typeRegister),
    );
    if (registers == null) {
      return ListTypeRegistersModel(typeRegister: typeRegister);
    }
    final mapJson = Map<String, dynamic>.from(jsonDecode(registers) as Map<String, dynamic>);
    final listRegistersModel = ListTypeRegistersModel.fromJson(Map<String, dynamic>.from(mapJson));
    return listRegistersModel;
  }

  @override
  /// Persiste os registros fornecidos no disco.
  ///
  /// Parâmetros:
  /// - `data`: lista de registros e metadados do tipo a ser salva.
  ///
  /// Retorna:
  /// Um [Future] concluído quando a persistência terminar.
  Future<void> saveData(ListTypeRegistersModel data) async {
    await DiskStorage.saveString(
      directoryPath: _getDirectoryPath(data.typeRegister),
      fileName: _getFileName(data.typeRegister),
      content: jsonEncode(data.toJson()),
    );
  }

  @override
  Future<bool> shareData(TypeRegister type) async {
    final String directoryPath = _getDirectoryPath(type);
    final String fileName = _getFileName(type);
    final String path = DiskStorage.getFilePath(directoryPath, fileName);
    final file = File(path);

    await SharePlus.instance.share(ShareParams(uri: file.uri));
    return true;
  }

  String _getDirectoryPath(TypeRegister typeRegister) {
    return '$_directoryPath${Platform.pathSeparator}${typeRegister.name}';
  }

  String _getFileName(TypeRegister typeRegister) {
    return '$_fileName${typeRegister.name}.json';
  }
}
