import 'package:flutter_test/flutter_test.dart';
import 'package:overlay_view_logger/overlay_register.dart';
import 'package:overlay_view_logger/src/data/datasource/drivers/memory_object_data_source.dart';

void main() {
  test(
    'Excluir uma ocorrência idêntica preserva a outra mesmo após nova consulta',
    () async {
      final storage = MemoryObjectDataSource();
      final manager = DataManager(registerProvider: storage);
      final log = RegisterEntity(
        title: 'Duplicado',
        tag: 'rede',
        description: 'Resposta',
        typeObject: 'String',
        typeRegister: TypeRegister.info,
      );
      await manager.addRegister(log);
      await manager.addRegister(log);
      final entries = await manager.getAllRegisters();
      await manager.getRegistersByType(TypeRegister.info);
      await manager.removeRegister(entries.last);
      await manager.removeRegister(entries.last);
      final reopened = DataManager(registerProvider: storage);
      expect(await reopened.getAllRegisters(), [same(entries.first)]);
    },
  );

  test(
    'Duas exclusões e uma inclusão concorrentes preservam o novo registro',
    () async {
      final manager = DataManager(registerProvider: MemoryObjectDataSource());
      final log = RegisterEntity(
        title: 'Log',
        tag: '',
        description: '',
        typeObject: 'String',
        typeRegister: TypeRegister.info,
      );
      await manager.addRegister(log);
      final entries = await manager.addRegister(log);
      await Future.wait<void>([
        manager.removeRegister(entries.first),
        manager.addRegister(log).then<void>((_) {}),
        manager.removeRegister(entries.last),
      ]);
      final remaining = await manager.getAllRegisters();
      expect(remaining, hasLength(1));
      expect(entries, isNot(contains(remaining.single)));
    },
  );
}
