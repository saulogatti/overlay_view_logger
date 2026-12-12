import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/domain/type_register.dart';
import 'package:overlay_view_logger/src/view/controllers/overlay_bloc.dart';
import 'package:overlay_view_logger/src/view/controllers/overlay_bloc_state.dart';
import 'package:overlay_view_logger/src/view/extensions/registry_extension.dart';
import 'package:overlay_view_logger/src/view/overlay_box_view.dart';
import 'package:overlay_view_logger/src/view/widgets/list_widget.dart';

class OverlayBaseView extends StatefulWidget {
  const new({super.key});

  @override
  State<OverlayBaseView> createState() => _OverlayBaseViewState();
}

class _OverlayBaseViewState extends State<OverlayBaseView> {
  TypeRegister selectedTypeRegister = TypeRegister.debug;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros'),
        leading: IconButton(
          onPressed: () {
            if (OverlayBoxView.overlayEntry != null) {
              OverlayBoxView.removeOverlayAppView();
            } else {
              Navigator.of(context).pop();
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.add))],
      ),
      body: BlocBuilder<OverlayBloc, OverlayBlocState>(
        builder: (context, state) {
          return switch (state) {
            OverlayBlocStateInitial() => _buildSuccessEmpty(),
            OverlayBlocStateLoading() => const Center(child: CircularProgressIndicator()),
            OverlayBlocStateError(:final error) => Center(child: Text(error.toString())),
            OverlayBlocStateSuccess(:final registers) =>
              registers.isEmpty
                  ? _buildSuccessEmpty()
                  : Column(
                      children: [
                        DropdownButton<TypeRegister>(
                          alignment: Alignment.center,
                          items: [
                            DropdownMenuItem(
                              value: TypeRegister.debug,
                              child: Text(
                                TypeRegister.debug.nameUppercase,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: TypeRegister.debug.color,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: TypeRegister.info,
                              child: Text(
                                TypeRegister.info.nameUppercase,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: TypeRegister.info.color,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: TypeRegister.warning,
                              child: Text(
                                TypeRegister.warning.nameUppercase,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: TypeRegister.warning.color,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: TypeRegister.error,
                              child: Text(
                                TypeRegister.error.nameUppercase,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: TypeRegister.error.color,
                                ),
                              ),
                            ),
                          ],
                          value: selectedTypeRegister,
                          onChanged: (value) {
                            selectedTypeRegister = value!;
                            context.read<OverlayBloc>().getRegistersByType(selectedTypeRegister);
                          },
                        ),
                        _buildSuccessEmpty(),
                        Expanded(child: ListWidget(registers: registers)),
                      ],
                    ),
          };
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    context.read<OverlayBloc>().getAllRegisters();
  }

  Widget _buildSuccessEmpty() {
    return Center(
      child: TextButton(
        onPressed: () {
          context.read<OverlayBloc>().addRegister(
            RegisterEntity(
              title: 'Teste',
              description: 'Teste',
              tag: 'Teste',
              typeObject: 'Teste',
              typeRegister: TypeRegister.debug,
            ),
          );
          context.read<OverlayBloc>().addRegister(
            RegisterEntity(
              title: 'Teste',
              description: 'Teste',
              tag: 'Teste',
              typeObject: 'Teste',
              typeRegister: TypeRegister.info,
            ),
          );
          context.read<OverlayBloc>().addRegister(
            RegisterEntity(
              title: 'Teste',
              description: 'Teste',
              tag: 'Teste',
              typeObject: 'Teste',
              typeRegister: TypeRegister.warning,
            ),
          );
          context.read<OverlayBloc>().addRegister(
            RegisterEntity(
              title: 'Teste',
              description: StackTrace.current.toString(),
              tag: 'Teste Do tipo de erro',
              typeObject: runtimeType.toString(),
              typeRegister: TypeRegister.error,
            ),
          );
        },
        child: const Text('Adicionar registro'),
      ),
    );
  }
}
