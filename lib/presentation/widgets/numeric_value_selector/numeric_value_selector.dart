import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/step_button.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/toast_handler.dart';

/// Provides synchronized slider, step button, and text field value controls.
class NumericValueSelector extends StatefulWidget {
  final String label;
  final String? unit;
  final int value;
  final int decrementStep;
  final int incrementStep;
  final int minValue;
  final int maxValue;
  final ValueChanged<int>? onChanged;

  const NumericValueSelector({
    super.key,
    required this.label,
    this.unit,
    this.value = 0,
    this.decrementStep = 1,
    this.incrementStep = 1,
    this.minValue = 0,
    this.maxValue = 100,
    this.onChanged,
  }) : assert(
         value >= minValue && value <= maxValue,
         'initialValue must be between minValue and maxValue',
       ),
       assert(minValue <= maxValue, 'minValue cannot be greater than maxValue'),
       assert(decrementStep > 0, 'decrementStep must be greater than 0'),
       assert(incrementStep > 0, 'incrementStep must be greater than 0');

  @override
  State<NumericValueSelector> createState() => _NumericValueSelectorState();
}

class _NumericValueSelectorState extends State<NumericValueSelector> {
  late final FocusNode _focusNode = FocusNode()
    ..addListener(_handleFocusChanged);
  late int _currentValue = widget.value;
  late final TextEditingController _textController = TextEditingController(
    text: _currentValue.toString(),
  );

  int? get _sliderDivisions {
    final int range = widget.maxValue - widget.minValue;
    return range > 0 ? range : null;
  }

  @override
  void didUpdateWidget(covariant NumericValueSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _currentValue = widget.value;
        if (!_focusNode.hasFocus) {
          _textController.text = _currentValue.toString();
        }
      });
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
            Expanded(flex: 4, child: InputLabel(label: widget.label)),

            // Text input ----------------------------------------------
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: _textController,
                focusNode: _focusNode,
                onChanged: _applyTypedValue,
                onEditingComplete: () => FocusScope.of(context).unfocus(),
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                keyboardType: .number,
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
                  ? _decrementValue
                  : null,
            ),

            // Slider input ----------------------------------------------
            Expanded(
              child: Slider(
                value: _currentValue.toDouble(),
                min: widget.minValue.toDouble(),
                max: widget.maxValue.toDouble(),
                divisions: _sliderDivisions,
                label: '$_currentValue',
                onChanged: (double value) => _applyValue(value.round()),
              ),
            ),

            // Increment input ----------------------------------------------
            StepButton(
              symbol: '+',
              onPressed: _currentValue < widget.maxValue
                  ? _incrementValue
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  /// Applies a value from the slider or buttons and synchronizes the text field.
  void _applyValue(int newValue) {
    final int clampedValue = newValue.clamp(widget.minValue, widget.maxValue);
    setState(() {
      _currentValue = clampedValue;
      _textController.text = clampedValue.toString();
    });
    widget.onChanged?.call(clampedValue);
  }

  void _decrementValue() => _applyValue(_currentValue - widget.decrementStep);

  void _incrementValue() => _applyValue(_currentValue + widget.incrementStep);

  /// Applies valid input without changing text or interrupting typing.
  void _applyTypedValue(String rawValue) {
    final int? typedValue = int.tryParse(rawValue);
    if (typedValue == null ||
        typedValue < widget.minValue ||
        typedValue > widget.maxValue) {
      return;
    }

    setState(() => _currentValue = typedValue);
    widget.onChanged?.call(typedValue);
  }

  void _handleFocusChanged() {
    if (_focusNode.hasFocus) return;

    final int? typedValue = int.tryParse(_textController.text);
    if (typedValue != null &&
        typedValue >= widget.minValue &&
        typedValue <= widget.maxValue) {
      return;
    }

    final int correctedValue = (typedValue ?? _currentValue).clamp(
      widget.minValue,
      widget.maxValue,
    );
    _applyValue(correctedValue);
    ToastHandler.showWarning(
      '${context.locale.invalidValue} [${widget.minValue}–${widget.maxValue}].',
    );
  }
}
