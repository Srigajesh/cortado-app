import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../application/details_controller.dart';
import '../domain/details_models.dart';
import 'widgets/details_widgets.dart';

/// Saved addresses. With [pick] a tap selects the address and returns.
class AddressListScreen extends ConsumerWidget {
  const AddressListScreen({super.key, this.pick = false});
  final bool pick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(addressBookProvider);
    final ctrl = ref.read(addressBookProvider.notifier);
    return DetailsPage(
      title: AppStrings.myAddresses,
      children: [
        if (book.items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: InfoNote(AppStrings.noAddresses),
          ),
        for (final a in book.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SavedTile(
              icon: switch (a.label) {
                'Work' => Icons.work_outline_rounded,
                'Other' => Icons.place_outlined,
                _ => Icons.home_outlined,
              },
              title: a.label,
              subtitle: '${a.line1}\n${a.line2}',
              selected: a.id == book.selectedId,
              onTap: () {
                ctrl.select(a.id);
                if (pick) context.pop();
              },
              onDelete: () async {
                final ok = await AppDialog.confirm(
                  context,
                  title: AppStrings.deleteAddressTitle,
                  confirmLabel: AppStrings.remove,
                  destructive: true,
                );
                if (ok) ctrl.remove(a.id);
              },
            ),
          ),
        AddRow(
          label: AppStrings.addAddress,
          onTap: () => context.push(AppRoutes.addAddress),
        ),
      ],
    );
  }
}

class AddAddressScreen extends ConsumerStatefulWidget {
  const AddAddressScreen({super.key});

  @override
  ConsumerState<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends ConsumerState<AddAddressScreen> {
  final _area = TextEditingController();
  final _block = TextEditingController();
  final _road = TextEditingController();
  final _building = TextEditingController();
  final _flat = TextEditingController();
  final _notes = TextEditingController();
  String _label = 'Home';
  bool _submitted = false;

  @override
  void dispose() {
    for (final c in [_area, _block, _road, _building, _flat, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _req(TextEditingController c) =>
      _submitted && c.text.trim().isEmpty ? AppStrings.fieldRequired : null;

  void _save() {
    setState(() => _submitted = true);
    if ([_area, _block, _road, _building].any((c) => c.text.trim().isEmpty)) {
      return;
    }
    ref
        .read(addressBookProvider.notifier)
        .add(
          Address(
            id: AddressBook.nextId(),
            label: _label,
            area: _area.text.trim(),
            block: _block.text.trim(),
            road: _road.text.trim(),
            building: _building.text.trim(),
            flat: _flat.text.trim(),
            notes: _notes.text.trim(),
          ),
        );
    AppSnackbar.show(context, AppStrings.addressSaved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);
    return DetailsPage(
      title: AppStrings.addAddress,
      actionLabel: AppStrings.saveAddress,
      onAction: _save,
      children: [
        DetailsSection(
          AppStrings.saveAs,
          ChoiceChips(
            options: const ['Home', 'Work', 'Other'],
            selected: _label,
            onSelect: (v) => setState(() => _label = v),
          ),
        ),
        AppTextField(
          label: AppStrings.areaLabel,
          hint: 'e.g. Seef, Manama',
          controller: _area,
          errorText: _req(_area),
          textInputAction: TextInputAction.next,
        ),
        gap,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: AppStrings.blockLabel,
                controller: _block,
                keyboardType: TextInputType.number,
                errorText: _req(_block),
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: AppStrings.roadLabel,
                controller: _road,
                keyboardType: TextInputType.number,
                errorText: _req(_road),
                textInputAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        gap,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: AppStrings.buildingLabel,
                controller: _building,
                errorText: _req(_building),
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: AppStrings.flatLabel,
                controller: _flat,
                textInputAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        gap,
        AppTextField(
          label: AppStrings.driverNotes,
          hint: AppStrings.driverNotesHint,
          controller: _notes,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}
