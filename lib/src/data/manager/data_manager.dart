import 'package:overlay_view_logger/src/data/datasource/register_datasource_provider.dart';
import 'package:overlay_view_logger/src/data/models/list_type_registers_model.dart';
import 'package:overlay_view_logger/src/data/models/register_model.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/domain/type_register.dart';

/// Gerencia a persistência e o cache de registros por [TypeRegister].
///
/// Esta classe delega a leitura e escrita para um [RegisterDataSourceProvider]
/// e mantém um mapa em memória para reduzir leituras repetidas.
class DataManager {
  /// Cria um [DataManager] usando o [registerProvider] como fonte de dados.
  new({required this.registerProvider});

  final RegisterDataSourceProvider registerProvider;

  final Map<TypeRegister, ListTypeRegistersModel> _mapTypeRegisters = {};

  Future<void> _pendingWrite = Future<void>.value();

  /// Adiciona um [RegisterEntity] ao tipo correspondente e devolve a lista atualizada.
  ///
  /// Parâmetros:
  /// - `register`: entidade a ser adicionada.
  ///
  /// Retorna:
  /// Uma lista com os registros do tipo do [register] após a inclusão.
  Future<List<RegisterEntity>> addRegister(RegisterEntity register) => _write(() async {
    final ListTypeRegistersModel current = await _getTypeRegisters(register.typeRegister);
    final updated = ListTypeRegistersModel(
      typeRegister: register.typeRegister,
      listRegisters: [...current.listRegisters, RegisterModel.fromEntity(register)],
    );
    await registerProvider.saveData(updated);
    _mapTypeRegisters[register.typeRegister] = updated;
    return updated.listRegistersEntities;
  });

  /// Retorna todos os registros persistidos, agregados por tipo.
  ///
  /// Retorna:
  /// Uma lista contendo registros de todos os [TypeRegister] disponíveis.
  Future<List<RegisterEntity>> getAllRegisters() async {
    final listRegistersEntities = <RegisterEntity>[];
    for (final TypeRegister type in TypeRegister.values) {
      final ListTypeRegistersModel current = await _getTypeRegisters(type);
      listRegistersEntities.addAll(current.listRegistersEntities);
    }
    return listRegistersEntities;
  }

  /// Retorna os registros persistidos para o [typeRegister] informado.
  ///
  /// Parâmetros:
  /// - `typeRegister`: tipo de registro a ser consultado.
  ///
  /// Retorna:
  /// A lista de registros daquele tipo.
  Future<List<RegisterEntity>> getRegistersByType(TypeRegister typeRegister) async {
    final ListTypeRegistersModel listTypeRegistersModel = await _getTypeRegisters(typeRegister);
    return listTypeRegistersModel.listRegistersEntities;
  }

  /// Remove todos os registros persistidos, independente do tipo.
  Future<void> removeAllRegisters() => _write(() async {
    _mapTypeRegisters.clear();
    for (final TypeRegister typeRegister in TypeRegister.values) {
      await registerProvider.saveData(ListTypeRegistersModel(typeRegister: typeRegister));
    }
  });

  /// Exclui a ocorrência retornada por uma consulta deste gerenciador.
  Future<void> removeRegister(RegisterEntity register) => _write(() async {
    final ListTypeRegistersModel current = await _getTypeRegisters(register.typeRegister);
    final List<RegisterModel> remaining = current.listRegisters.toList();
    if (!remaining.remove(register)) return;
    final updated = ListTypeRegistersModel(
      typeRegister: register.typeRegister,
      listRegisters: remaining,
    );
    await registerProvider.saveData(updated);
    _mapTypeRegisters[register.typeRegister] = updated;
  });

  /// Remove todos os registros persistidos para o tipo informado.
  ///
  /// Parâmetros:
  /// - `typeRegister`: tipo de registros a serem removidos.
  Future<void> removeRegistersByType({required TypeRegister typeRegister}) => _write(() async {
    _mapTypeRegisters.remove(typeRegister);
    await registerProvider.saveData(ListTypeRegistersModel(typeRegister: typeRegister));
  });

  Future<bool> shareRegisters(TypeRegister type) async {
    return await registerProvider.shareData(type);
  }

  Future<ListTypeRegistersModel> _getTypeRegisters(TypeRegister typeRegister) async {
    if (_mapTypeRegisters.containsKey(typeRegister)) {
      return _mapTypeRegisters[typeRegister]!;
    }
    final ListTypeRegistersModel listTypeRegistersModel = await registerProvider.getData(
      typeRegister,
    );
    return _mapTypeRegisters.putIfAbsent(typeRegister, () => listTypeRegistersModel);
  }

  Future<T> _write<T>(Future<T> Function() operation) {
    final Future<T> result = _pendingWrite.then((_) => operation());
    _pendingWrite = result.then<void>((_) {}, onError: (Object error, StackTrace stack) {});
    return result;
  }
}

extension on ListTypeRegistersModel {
  // Os modelos são entidades imutáveis. Preservar suas referências distingue
  // ocorrências idênticas, inclusive em registros antigos sem identificador.
  List<RegisterEntity> get listRegistersEntities => List<RegisterEntity>.of(listRegisters);
}
