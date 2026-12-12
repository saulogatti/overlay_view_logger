import 'dart:async';

import 'package:log_custom_printer/log_custom_printer.dart';
import 'package:overlay_view_logger/src/core/logs/log_app.dart';
import 'package:overlay_view_logger/src/data/datasource/drivers/memory_object_data_source.dart';
import 'package:overlay_view_logger/src/data/manager/data_manager.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/domain/repositories/register_repository.dart';
import 'package:overlay_view_logger/src/domain/result/error_obj.dart';
import 'package:overlay_view_logger/src/domain/result/result_obj.dart';
import 'package:overlay_view_logger/src/domain/type_register.dart';

/// Repositório que persiste e consulta [RegisterEntity] usando [DataManager].
///
/// Esta implementação encapsula a interação com a camada de dados e devolve o
/// resultado no formato [Result], evitando propagar exceções para a camada de
/// view (failures são convertidas em [ErrorObj]).
///
/// {@category controllers}
class RegisterRepositoryImpl implements RegisterRepository {
  factory() {
    _instance ??= RegisterRepositoryImpl._internal();
    return _instance!;
  }
  new _internal();
  static RegisterRepositoryImpl? _instance;

  final _removals = StreamController<RegisterEntity>.broadcast(sync: true);
  final DataManager dataManager = DataManager(registerProvider: MemoryObjectDataSource());

  @override
  Stream<RegisterEntity> get removedRegisters => _removals.stream;

  @override
  /// Adiciona um [RegisterEntity] ao armazenamento e retorna a lista atual.
  ///
  /// Parâmetros:
  /// - `register`: entidade de registro a ser adicionada.
  ///
  /// Retorna:
  /// Um [Result] com a lista de registros atualizada em caso de sucesso, ou
  /// `Result.failure(ErrorObj)` em caso de falha.
  Future<Result<List<RegisterEntity>, ErrorObj>> addRegister(RegisterEntity register) async {
    try {
      final List<RegisterEntity> registers = await dataManager.addRegister(register);
      return Result.success(registers);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  /// Retorna todos os registros persistidos, agregados por tipo.
  ///
  /// Retorna:
  /// Um [Result] contendo a lista completa de registros em caso de sucesso, ou
  /// `Result.failure(ErrorObj)` em caso de falha.
  Future<Result<List<RegisterEntity>, ErrorObj>> getAllRegisters() async {
    try {
      final List<RegisterEntity> registers = await dataManager.getAllRegisters();
      final List<LoggerObjectBase> logs = await loggerApp.getAllLogs();
      for (final log in logs) {
        registers.add(
          RegisterEntity(
            typeRegister: TypeRegister.error,

            createdAt: log.logCreationDate,
            title: log.className,
            description: log.getMessage(withColor: false),
            tag: log.tag,
            typeObject: log.runtimeType.toString(),
          ),
        );
      }
      return Result.success(registers);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  /// Retorna todos os registros persistidos para o tipo informado.
  ///
  /// Parâmetros:
  /// - `type`: tipo do registro a ser consultado.
  ///
  /// Retorna:
  /// Um [Result] com a lista de registros daquele tipo em caso de sucesso, ou
  /// `Result.failure(ErrorObj)` em caso de falha.
  Future<Result<List<RegisterEntity>, ErrorObj>> getRegistersByType({
    required TypeRegister type,
  }) async {
    try {
      final List<RegisterEntity> registers = await dataManager.getRegistersByType(type);
      final List<LoggerObjectBase> logs = await loggerApp.getAllLogs();
      for (final log in logs) {
        registers.add(
          RegisterEntity(
            typeRegister: TypeRegister.error,

            createdAt: log.logCreationDate,
            title: log.className,
            description: log.getMessage(withColor: false),
            tag: log.tag,
            typeObject: log.runtimeType.toString(),
          ),
        );
      }
      return Result.success(registers);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  /// Remove todos os registros persistidos, independente do tipo.
  ///
  /// Retorna:
  /// Um [Result] com `null` em caso de sucesso, ou `Result.failure(ErrorObj)`
  /// em caso de falha.
  Future<Result<void, ErrorObj>> removeAllRegisters() async {
    try {
      await dataManager.removeAllRegisters();
      return Result.success(null);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  Future<Result<void, ErrorObj>> removeRegister(RegisterEntity register) async {
    try {
      await dataManager.removeRegister(register);
      _removals.add(register);
      return Result.success(null);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  /// Remove todos os registros persistidos para o tipo informado.
  ///
  /// Parâmetros:
  /// - `type`: tipo de registro a ser removido.
  ///
  /// Retorna:
  /// Um [Result] com `null` em caso de sucesso, ou `Result.failure(ErrorObj)`
  /// em caso de falha.
  Future<Result<void, ErrorObj>> removeRegistersByType({required TypeRegister type}) async {
    try {
      await dataManager.removeRegistersByType(typeRegister: type);
      return Result.success(null);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }

  @override
  Future<Result<bool, ErrorObj>> shareRegisters({required TypeRegister type}) async {
    try {
      await dataManager.shareRegisters(type);
      return Result.success(true);
    } on Exception catch (error, stackTrace) {
      return Result.failure(
        ErrorObj(message: error.toString(), description: stackTrace.toString()),
      );
    }
  }
}
