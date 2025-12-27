import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/reason_provider.dart';

class ReasonPicker extends ConsumerWidget {
  final Function(String, String) onSelect;
  const ReasonPicker({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reasons = ref.watch(reasonProvider);

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: reasons.when(
        data: (list) => ListView(
          children: list.map<Widget>((p) {
            return ExpansionTile(
              title: Text(p['label']),
              children: (p['children'] ?? []).map<Widget>((c) {
                return ListTile(
                  title: Text(c['label']),
                  onTap: () {
                    onSelect(p['code'], c['code']);
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            );
          }).toList(),
        ),
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (_, __) =>
        const Center(child: Text('Error loading reasons')),
      ),
    );
  }
}
