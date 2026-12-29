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

/// Saved cars. With [pick] a tap selects the car and returns.
class CarListScreen extends ConsumerWidget {
  const CarListScreen({super.key, this.pick = false});
  final bool pick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(garageProvider);
    final ctrl = ref.read(garageProvider.notifier);
    return DetailsPage(
      title: AppStrings.myCars,
      children: [
        if (book.items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: InfoNote(AppStrings.noCars),
          ),
        for (final c in book.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SavedTile(
              icon: Icons.directions_car_outlined,
              title: c.title,
              subtitle: c.subtitle,
              selected: c.id == book.selectedId,
              onTap: () {
                ctrl.select(c.id);
                if (pick) context.pop();
              },
              onDelete: () async {
                final ok = await AppDialog.confirm(
                  context,
                  title: AppStrings.deleteCarTitle,
                  confirmLabel: AppStrings.remove,
                  destructive: true,
                );
                if (ok) ctrl.remove(c.id);
              },
            ),
          ),
        AddRow(
          label: AppStrings.addCar,
          onTap: () => context.push(AppRoutes.addCar),
        ),
      ],
    );
  }
}

class AddCarScreen extends ConsumerStatefulWidget {
  const AddCarScreen({super.key});

  @override
  ConsumerState<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends ConsumerState<AddCarScreen> {
  final _make = TextEditingController();
  final _model = TextEditingController();
  final _plate = TextEditingController();
  String _color = 'White';
  bool _submitted = false;

  static const _colors = [
    'White',
    'Black',
    'Silver',
    'Grey',
    'Blue',
    'Red',
    'Other',
  ];

  @override
  void dispose() {
    _make.dispose();
    _model.dispose();
    _plate.dispose();
    super.dispose();
  }

  String? _req(TextEditingController c) =>
      _submitted && c.text.trim().isEmpty ? AppStrings.fieldRequired : null;

  void _save() {
    setState(() => _submitted = true);
    if ([_make, _model, _plate].any((c) => c.text.trim().isEmpty)) return;
    ref
        .read(garageProvider.notifier)
        .add(
          Car(
            id: Garage.nextId(),
            make: _make.text.trim(),
            model: _model.text.trim(),
            color: _color,
            plate: _plate.text.trim().toUpperCase(),
          ),
        );
    AppSnackbar.show(context, AppStrings.carSaved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return DetailsPage(
      title: AppStrings.addCar,
      actionLabel: AppStrings.saveCar,
      onAction: _save,
      children: [
        AppTextField(
          label: AppStrings.carMake,
          hint: 'e.g. Toyota',
          controller: _make,
          errorText: _req(_make),
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.carModel,
          hint: 'e.g. Camry',
          controller: _model,
          errorText: _req(_model),
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.carPlate,
          hint: 'e.g. 123456',
          controller: _plate,
          errorText: _req(_plate),
          textInputAction: TextInputAction.done,
        ),
        const SizedBox(height: 24),
        DetailsSection(
          AppStrings.carColor,
          ChoiceChips(
            options: _colors,
            selected: _color,
            onSelect: (v) => setState(() => _color = v),
          ),
        ),
      ],
    );
  }
}
