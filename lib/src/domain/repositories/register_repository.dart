import 'package:overlay_view_logger/src/core/errors/error_obj.dart';
import 'package:overlay_view_logger/src/core/result/result_obj.dart';
import 'package:overlay_view_logger/src/core/type_register.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';

/// {@category controllers}
/// Contrato do repositório responsável por operar dados de `RegisterEntity`.
abstract interface class RegisterRepository {
  Future<Result<List<RegisterEntity>, ErrorObj>> addRegister(RegisterEntity register);
  Future<Result<List<RegisterEntity>, ErrorObj>> getAllRegisters();
  Future<Result<List<RegisterEntity>, ErrorObj>> getRegistersByType({required TypeRegister type});

  /// Notifica as listas abertas após a exclusão de uma ocorrência.
  Stream<RegisterEntity> get removedRegisters;

  /// Exclui apenas a ocorrência selecionada em uma consulta do repositório.
  Future<Result<void, ErrorObj>> removeRegister(RegisterEntity register);

  // Remove todo
  Future<Result<void, ErrorObj>> removeAllRegisters();
  // Remove todo por tipo de registro
  Future<Result<void, ErrorObj>> removeRegistersByType({required TypeRegister type});
}
