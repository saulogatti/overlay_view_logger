import 'package:material_ui/material_ui.dart';

import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/view/widgets/card_widget.dart';

class ListWidget extends StatelessWidget {
  const ListWidget({required this.registers, super.key});
  final List<RegisterEntity> registers;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: registers.length,
      itemBuilder: (context, index) => CardWidget(register: registers[index]),
    );
  }
}
