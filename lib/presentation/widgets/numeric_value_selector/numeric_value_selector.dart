import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/step_button.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/toast_handler.dart';

/// Provides synchronized slider, step button, and text field value controls.
class NumericValueSelector extends StatefulWidget {
  final String? help;
  final String label;
  final String? unit;
  final int value;
  final int minValue;
  final int maxValue;

  /// Number of decimal places represented by the integer value.
  final int decimalPlaces;
  final int sliderDivisions;
  final ValueChanged<int>? onChanged;

  const NumericValueSelector({
    super.key,
    this.help,
    required this.label,
    this.unit,
    this.value = 0,
    this.minValue = 0,
    this.maxValue = 100,
    this.decimalPlaces = 0,
    this.sliderDivisions = 10,
    this.onChanged,
  }) : assert(minValue <= maxValue),
       assert(decimalPlaces >= 0 && decimalPlaces <= 3),
       assert(sliderDivisions > 0);

  @override
  State<NumericValueSelector> createState() => _NumericValueSelectorState();
}

class _NumericValueSelectorState extends State<NumericValueSelector> {
  late final FocusNode _focusNode = FocusNode()
    ..addListener(_handleFocusChanged);
  late int _currentValue = widget.value.clamp(widget.minValue, widget.maxValue);
  final _textController = TextEditingController();
  NumberFormat get _decimalFormat =>
      NumberFormat.decimalPatternDigits(
          locale: _localeName,
          decimalDigits: widget.decimalPlaces,
        )
        ..minimumFractionDigits = 0
        ..turnOffGrouping();
  String? _localeName;

  String _format(int value) => widget.decimalPlaces > 0
      ? _decimalFormat.format(value / [1, 10, 100, 1000][widget.decimalPlaces])
      : value.toString();

  int? _parse(String text) {
    if (widget.decimalPlaces == 0) return int.tryParse(text);
    final normalized = text.trim().replaceAll(',', '.');
    if (!RegExp(
      r'^-?(?:[0-9]+(?:\.[0-9]{0,3})?|\.[0-9]{1,3})$',
    ).hasMatch(normalized)) {
      return null;
    }
    final parts = normalized.split('.');
    final fraction = parts.length == 2 ? parts.last : '';
    if (fraction.length > widget.decimalPlaces) return null;
    return int.tryParse(
      parts.first + fraction.padRight(widget.decimalPlaces, '0'),
    );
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
  void didUpdateWidget(covariant NumericValueSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    final valueChanged = widget.value != oldWidget.value;
    final boundsChanged =
        widget.minValue != oldWidget.minValue ||
        widget.maxValue != oldWidget.maxValue;
    final unitChanged = widget.decimalPlaces != oldWidget.decimalPlaces;
    if (!valueChanged && !boundsChanged && !unitChanged) return;

    final value = valueChanged ? widget.value : _currentValue;
    final bounded = value.clamp(widget.minValue, widget.maxValue);
    if (unitChanged ||
        !_focusNode.hasFocus ||
        bounded != value ||
        bounded != _currentValue) {
      _textController.text = _format(bounded);
    }
    _currentValue = bounded;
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
                inputFormatters: widget.decimalPlaces == 2
                    ? [
                        TextInputFormatter.withFunction((oldValue, newValue) {
                          return RegExp(
                                r'^-?[0-9]*([.,][0-9]{0,2})?$',
                              ).hasMatch(newValue.text)
                              ? newValue
                              : oldValue;
                        }),
                      ]
                    : null,
                focusNode: _focusNode,
                onChanged: _handleTypedValue,
                onEditingComplete: () => FocusScope.of(context).unfocus(),
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: widget.decimalPlaces > 0,
                  signed: widget.minValue < 0,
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
          children: [
            // Decrement input ----------------------------------------------
            StepButton(
              symbol: '−',
              onPressed: _currentValue > widget.minValue
                  ? () => _moveToDivision(forward: false)
                  : null,
            ),

            // Slider input ----------------------------------------------
            Expanded(
              child: Slider(
                value: _currentValue.toDouble(),
                min: widget.minValue.toDouble(),
                max: widget.maxValue.toDouble(),
                divisions: widget.sliderDivisions,
                label: _format(_currentValue),
                onChanged: (value) => _applyValue(value.round()),
              ),
            ),

            // Increment input ----------------------------------------------
            StepButton(
              symbol: '+',
              onPressed: _currentValue < widget.maxValue
                  ? () => _moveToDivision(forward: true)
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  /// Applies a value from the slider or buttons and synchronizes the text field.
  void _applyValue(int newValue) {
    final clampedValue = newValue.clamp(widget.minValue, widget.maxValue);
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
        typedValue >= widget.minValue &&
        typedValue <= widget.maxValue) {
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
      '${context.locale.invalidValue} [${_format(widget.minValue)}–${_format(widget.maxValue)}].',
    );
  }

  void _handleFocusChanged() {
    if (!_focusNode.hasFocus) {
      _handleTypedValue(_textController.text, editingComplete: true);
    }
  }

  void _moveToDivision({required bool forward}) {
    final min = widget.minValue.toDouble();
    final max = widget.maxValue.toDouble();
    final divisions = widget.sliderDivisions;
    for (var offset = 1; offset <= divisions; offset++) {
      final index = forward ? offset : divisions - offset;
      final value = index == 0
          ? widget.minValue
          : index == divisions
          ? widget.maxValue
          : (min + (index / divisions) * (max - min)).round();
      if (forward ? value > _currentValue : value < _currentValue) {
        _applyValue(value);
        return;
      }
    }
  }
}
