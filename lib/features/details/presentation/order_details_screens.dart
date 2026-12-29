import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/quantity_stepper.dart';
import '../../auth/application/session_controller.dart';
import '../../branches/application/branches_controller.dart';
import '../../ordering/presentation/order_setup_sheet.dart';
import '../application/details_controller.dart';
import '../domain/details_models.dart';
import 'widgets/details_widgets.dart';

/// The café the order goes to, with a shortcut to change it.
class _CafeSummary extends ConsumerWidget {
  const _CafeSummary();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cafe = ref.watch(selectedCafeProvider);
    return SavedTile(
      icon: Icons.storefront_outlined,
      title: cafe.name,
      subtitle: cafe.address,
      selected: false,
      onTap: () => showOrderSetup(context),
      trailingText: AppStrings.changeOrderSetup,
    );
  }
}

class _TimeSection extends ConsumerWidget {
  const _TimeSection(this.title);
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(orderDetailsProvider);
    return DetailsSection(
      title,
      ChoiceChips(
        options: timeSlots,
        selected: d.slot,
        onSelect: (v) => ref
            .read(orderDetailsProvider.notifier)
            .update((s) => s.copyWith(slot: v)),
      ),
    );
  }
}

/// Free-text field bound to a field of [OrderDetails].
class _NoteField extends ConsumerStatefulWidget {
  const _NoteField({
    required this.label,
    required this.hint,
    required this.read,
    required this.write,
  });
  final String label, hint;
  final String Function(OrderDetails) read;
  final OrderDetails Function(OrderDetails, String) write;

  @override
  ConsumerState<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends ConsumerState<_NoteField> {
  late final _c = TextEditingController(
    text: widget.read(ref.read(orderDetailsProvider)),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppTextField(
    label: widget.label,
    hint: widget.hint,
    controller: _c,
    onChanged: (v) => ref
        .read(orderDetailsProvider.notifier)
        .update((s) => widget.write(s, v)),
  );
}

class DeliveryDetailsScreen extends ConsumerWidget {
  const DeliveryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(addressBookProvider);
    final d = ref.watch(orderDetailsProvider);
    final sel = book.items.where((a) => a.id == book.selectedId).firstOrNull;
    return DetailsPage(
      title: AppStrings.deliveryDetails,
      actionLabel: AppStrings.done,
      onAction: () {
        if (sel == null) {
          AppSnackbar.show(context, AppStrings.addressRequired);
          return;
        }
        context.pop();
      },
      children: [
        DetailsSection(
          AppStrings.deliverTo,
          Column(
            children: [
              if (sel != null)
                SavedTile(
                  icon: Icons.home_outlined,
                  title: sel.label,
                  subtitle: '${sel.line1}\n${sel.line2}',
                  selected: true,
                  onTap: () => context.push('${AppRoutes.addresses}?pick=1'),
                  trailingText: AppStrings.changeOrderSetup,
                )
              else
                AddRow(
                  label: AppStrings.addAddress,
                  onTap: () => context.push(AppRoutes.addAddress),
                ),
            ],
          ),
        ),
        const DetailsSection(AppStrings.fromCafe, _CafeSummary()),
        const _TimeSection(AppStrings.deliveryTime),
        DetailsSection(
          AppStrings.instructions,
          Column(
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.orange,
                title: Text(
                  AppStrings.leaveAtDoor,
                  style: AppTypography.bodyLarge,
                ),
                value: d.leaveAtDoor,
                onChanged: (v) => ref
                    .read(orderDetailsProvider.notifier)
                    .update((s) => s.copyWith(leaveAtDoor: v)),
              ),
              _NoteField(
                label: AppStrings.driverNotes,
                hint: AppStrings.driverNotesHint,
                read: (s) => s.instructions,
                write: (s, v) => s.copyWith(instructions: v),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Take-away: who collects and when.
class PickupDetailsScreen extends ConsumerWidget {
  const PickupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider);
    return DetailsPage(
      title: AppStrings.pickupDetails,
      actionLabel: AppStrings.done,
      onAction: () => context.pop(),
      children: [
        const DetailsSection(AppStrings.pickUpFrom, _CafeSummary()),
        const _TimeSection(AppStrings.pickupTime),
        DetailsSection(
          AppStrings.collector,
          _NoteField(
            label: AppStrings.collectorName,
            hint: user?.fullName ?? AppStrings.collectorHint,
            read: (s) => s.collector,
            write: (s, v) => s.copyWith(collector: v),
          ),
        ),
        const InfoNote(AppStrings.pickupNote),
      ],
    );
  }
}

class CarPickupDetailsScreen extends ConsumerWidget {
  const CarPickupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(garageProvider);
    final sel = book.items.where((c) => c.id == book.selectedId).firstOrNull;
    return DetailsPage(
      title: AppStrings.carPickupDetails,
      actionLabel: AppStrings.done,
      onAction: () {
        if (sel == null) {
          AppSnackbar.show(context, AppStrings.carRequired);
          return;
        }
        context.pop();
      },
      children: [
        const DetailsSection(AppStrings.pickUpFrom, _CafeSummary()),
        DetailsSection(
          AppStrings.yourCar,
          Column(
            children: [
              if (sel != null)
                SavedTile(
                  icon: Icons.directions_car_outlined,
                  title: sel.title,
                  subtitle: sel.subtitle,
                  selected: true,
                  onTap: () => context.push('${AppRoutes.cars}?pick=1'),
                  trailingText: AppStrings.changeOrderSetup,
                )
              else
                AddRow(
                  label: AppStrings.addCar,
                  onTap: () => context.push(AppRoutes.addCar),
                ),
            ],
          ),
        ),
        const _TimeSection(AppStrings.pickupTime),
        DetailsSection(
          AppStrings.parkingSpot,
          _NoteField(
            label: AppStrings.parkingNote,
            hint: AppStrings.parkingHint,
            read: (s) => s.instructions,
            write: (s, v) => s.copyWith(instructions: v),
          ),
        ),
        const InfoNote(AppStrings.carPickupNote),
      ],
    );
  }
}

class DineInDetailsScreen extends ConsumerWidget {
  const DineInDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(orderDetailsProvider);
    final ctrl = ref.read(orderDetailsProvider.notifier);
    return DetailsPage(
      title: AppStrings.dineInDetails,
      actionLabel: AppStrings.done,
      onAction: () => context.pop(),
      children: [
        const DetailsSection(AppStrings.dineAt, _CafeSummary()),
        DetailsSection(
          AppStrings.guests,
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.guestCount(d.guests),
                  style: AppTypography.bodyLarge,
                ),
              ),
              QuantityStepper(
                value: d.guests,
                max: 12,
                onChanged: (v) => ctrl.update((s) => s.copyWith(guests: v)),
              ),
            ],
          ),
        ),
        DetailsSection(
          AppStrings.seating,
          ChoiceChips(
            options: const ['Indoor', 'Outdoor'],
            selected: d.indoor ? 'Indoor' : 'Outdoor',
            onSelect: (v) =>
                ctrl.update((s) => s.copyWith(indoor: v == 'Indoor')),
          ),
        ),
        const _TimeSection(AppStrings.arrivalTime),
        DetailsSection(
          AppStrings.notes,
          _NoteField(
            label: AppStrings.notes,
            hint: AppStrings.dineNotesHint,
            read: (s) => s.instructions,
            write: (s, v) => s.copyWith(instructions: v),
          ),
        ),
      ],
    );
  }
}
