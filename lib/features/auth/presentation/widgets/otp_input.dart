import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/theme/app_typography.dart';

/// Four-box one-time-code input. A transparent [TextField] on top captures the
/// keyboard (so paste / autofill / SMS suggestions work); boxes only render.
class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.length = 4,
    this.hasError = false,
    this.enabled = true,
    this.onCompleted,
  });

  final String value;
  final int length;
  final bool hasError;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final VoidCallback? onCompleted;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: AppDurations.normal,
  );

  @override
  void initState() {
    super.initState();
    _controller.text = widget.value;
    _focus.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(OtpInput old) {
    super.didUpdateWidget(old);
    if (_controller.text != widget.value) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
    if (widget.hasError && !old.hasError) _shake.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.value.length.clamp(0, widget.length - 1);
    return AnimatedBuilder(
      animation: _shake,
      builder: (context, child) {
        final dx =
            (1 - _shake.value) *
            10 *
            ((_shake.value * 8).floor().isEven ? 1 : -1);
        return Transform.translate(
          offset: Offset(_shake.isAnimating ? dx : 0, 0),
          child: child,
        );
      },
      child: Stack(
        children: [
          Row(
            children: [
              for (var i = 0; i < widget.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: _OtpBox(
                    digit: i < widget.value.length ? widget.value[i] : null,
                    focused: _focus.hasFocus && i == active && widget.enabled,
                    error: widget.hasError,
                  ),
                ),
              ],
            ],
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                enabled: widget.enabled,
                autofocus: true,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                showCursor: false,
                enableInteractiveSelection: false,
                onChanged: (v) {
                  widget.onChanged(v);
                  if (v.length == widget.length) widget.onCompleted?.call();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({this.digit, required this.focused, required this.error});
  final String? digit;
  final bool focused;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final border = error
        ? AppColors.error
        : focused
        ? AppColors.focus
        : AppColors.divider;
    return AnimatedContainer(
      duration: AppDurations.fast,
      curve: Curves.easeOut,
      height: 72,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: border, width: focused || error ? 2 : 1),
        boxShadow: const [
          BoxShadow(
            color: AppColors.otpShadow,
            offset: Offset(0, 6),
            blurRadius: 10,
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: AppDurations.fast,
        transitionBuilder: (c, a) => ScaleTransition(
          scale: Tween(
            begin: 0.6,
            end: 1.0,
          ).animate(CurvedAnimation(parent: a, curve: AppCurves.bounce)),
          child: FadeTransition(opacity: a, child: c),
        ),
        child: digit == null
            ? const SizedBox(key: ValueKey('empty'))
            : Text(digit!, key: ValueKey(digit), style: AppTypography.h2),
      ),
    );
  }
}
