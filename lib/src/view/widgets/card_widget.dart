import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/view/controllers/overlay_bloc.dart';
import 'package:overlay_view_logger/src/view/extensions/registry_extension.dart';
import 'package:overlay_view_logger/src/view/register_details_view.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({required this.register, super.key});
  final RegisterEntity register;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => RegisterDetailsView(register: register),
                ),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        register.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${register.typeRegister.name.toUpperCase()} · ${register.formattedCreatedAt}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: register.color),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Excluir registro',
            onPressed: () =>
                context.read<OverlayBloc>().removeRegister(register),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
