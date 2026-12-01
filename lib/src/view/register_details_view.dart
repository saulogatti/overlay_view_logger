import 'package:material_ui/material_ui.dart';
import 'package:overlay_view_logger/overlay_register.dart';
import 'package:overlay_view_logger/src/view/extensions/registry_extension.dart';

class RegisterDetailsView extends StatelessWidget {
  const RegisterDetailsView({required this.register, super.key});

  final RegisterEntity register;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do registro')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _DetailItem(label: 'Data de criação', value: register.formattedCreatedAt),
          _DetailItem(label: 'Tag', value: register.tag),
          _DetailItem(label: 'Título', value: register.title),
          _DetailItem(label: 'Descrição', value: register.description),

          _DetailItem(label: 'Tipo do objeto', value: register.typeObject),
          _DetailItem(label: 'Tipo do registro', value: register.typeRegister.name),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(value),
          ],
        ),
      ),
    );
  }
}
