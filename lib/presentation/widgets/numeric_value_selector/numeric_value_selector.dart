import 'package:flutter/material.dart';
import 'custom_slider.dart';
import 'package:intl/intl.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/step_button.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/toast_handler.dart';

/// Provides synchronized slider, step button, and text field value controls.
class NumericValueSelector<T extends num> extends StatefulWidget {
  final String? help;
  final String label;
  final String? unit;
  final T value;

  /// Finite stops in strictly increasing order.
  final List<T> values;
  final ValueChanged<T>? onChanged;

  const NumericValueSelector({
    super.key,
    this.help,
    required this.label,
    this.unit,
    required this.value,
    required this.values,
    this.onChanged,
  });

  @override
  State<NumericValueSelector<T>> createState() =>
      _NumericValueSelectorState<T>();
}

class _NumericValueSelectorState<T extends num>
    extends State<NumericValueSelector<T>> {
  T _bounded(T value) {
    final stops = widget.values;
    assert(stops.isNotEmpty && stops.every((v) => v.isFinite));
    assert(
      Iterable<int>.generate(
        stops.length - 1,
      ).every((i) => stops[i] < stops[i + 1]),
    );
    return value < stops.first
        ? stops.first
        : value > stops.last
        ? stops.last
        : value;
  }

  late final FocusNode _focusNode = FocusNode()
    ..addListener(_handleFocusChanged);
  late T _currentValue = _bounded(widget.value);
  final _textController = TextEditingController();
  String? _localeName;

  String _format(T value) => value
      .toString()
      .replaceFirst(RegExp(r'\.0$'), '')
      .replaceAll(
        '.',
        NumberFormat.decimalPattern(_localeName).symbols.DECIMAL_SEP,
      );

  T? _parse(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    final num? parsed = T == int
        ? int.tryParse(text)
        : T == double
        ? double.tryParse(text)
        : num.tryParse(text);
    return parsed is T && parsed.isFinite ? parsed : null;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context).toString();
    if (_localeName != locale) {
      _localeName = locale;
      _textController.text = _format(_currentValue);
    }
  }

  @override
  void didUpdateWidget(covariant NumericValueSelector<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = _bounded(
      widget.value != oldWidget.value ? widget.value : _currentValue,
    );
    if (next != _currentValue) {
      _currentValue = next;
      _textController.text = _format(next);
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          crossAxisAlignment: .start,
          children: [
            // Label ----------------------------------------------
            Expanded(
              flex: 4,
              child: InputLabel(help: widget.help, label: widget.label),
            ),

            // Text input ----------------------------------------------
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: _textController,
                focusNode: _focusNode,
                onChanged: _handleTypedValue,
                onEditingComplete: () => FocusScope.of(context).unfocus(),
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: T != int,
                  signed: widget.values.first < 0,
                ),
                textAlign: .end,
                decoration: InputDecoration(
                  isDense: true,
                  suffix: widget.unit != null
                      ? Text(
                          ' ${widget.unit}',
                          style: context.textTheme.labelMedium,
                        )
                      : null,
                ),
                style: context.textTheme.titleMedium,
              ),
            ),
          ],
        ),
        Row(
          spacing: AppSpacing.sm,
          children: [
            // Decrement input ----------------------------------------------
            StepButton(
              symbol: '−',
              onPressed: _currentValue > widget.values.first
                  ? () => _applyValue(
                      widget.values.lastWhere((v) => v < _currentValue),
                    )
                  : null,
            ),

            // Slider input ----------------------------------------------
            Expanded(
              child: CustomSlider<T>(
                values: widget.values,
                value: _currentValue,
                onChanged: _applyValue,
              ),
            ),

            // Increment input ----------------------------------------------
            StepButton(
              symbol: '+',
              onPressed: _currentValue < widget.values.last
                  ? () => _applyValue(
                      widget.values.firstWhere((v) => v > _currentValue),
                    )
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  /// Applies a value from the slider or buttons and synchronizes the text field.
  void _applyValue(T newValue) {
    final clampedValue = _bounded(newValue);
    setState(() {
      _currentValue = clampedValue;
      _textController.text = _format(clampedValue);
    });
    widget.onChanged?.call(clampedValue);
  }

  /// Handles typed input from the text field, validating and applying it.
  void _handleTypedValue(String rawValue, {bool editingComplete = false}) {
    final typedValue = _parse(rawValue);
    if (typedValue != null &&
        typedValue >= widget.values.first &&
        typedValue <= widget.values.last) {
      if (editingComplete) {
        _textController.text = _format(typedValue);
        return;
      }
      setState(() => _currentValue = typedValue);
      widget.onChanged?.call(typedValue);
      return;
    }

    if (!editingComplete) return;
    _applyValue(typedValue ?? _currentValue);
    ToastHandler.showWarning(
      '${context.locale.invalidValue} [${_format(widget.values.first)}–${_format(widget.values.last)}].',
    );
  }

  void _handleFocusChanged() {
    if (!_focusNode.hasFocus) {
      _handleTypedValue(_textController.text, editingComplete: true);
    }
  }
}
