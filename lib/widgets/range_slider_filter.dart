import 'package:flutter/material.dart';

class RangeSliderFilter extends StatefulWidget {
  final String label;
  final double min;
  final double max;
  final RangeValues? currentRange;
  final Function(RangeValues?) onChanged;

  const RangeSliderFilter({
    super.key,
    required this.label,
    required this.min,
    required this.max,
    required this.currentRange,
    required this.onChanged,
  });

  @override
  State<RangeSliderFilter> createState() => _RangeSliderFilterState();
}

class _RangeSliderFilterState extends State<RangeSliderFilter> {
  late RangeValues _currentRange;
  bool _isActive = false;

  @override
  void initState() {
    super.initState();
    _isActive = widget.currentRange != null;
    _currentRange = widget.currentRange ?? RangeValues(widget.min, widget.max);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Switch(
              value: _isActive,
              onChanged: (value) {
                setState(() {
                  _isActive = value;
                  if (value) {
                    widget.onChanged(_currentRange);
                  } else {
                    widget.onChanged(null);
                  }
                });
              },
            ),
          ],
        ),
        if (_isActive) ...[
          RangeSlider(
            values: _currentRange,
            min: widget.min,
            max: widget.max,
            divisions: (widget.max - widget.min).toInt(),
            labels: RangeLabels(
              _currentRange.start.round().toString(),
              _currentRange.end.round().toString(),
            ),
            onChanged: (RangeValues values) {
              setState(() {
                _currentRange = values;
                widget.onChanged(values);
              });
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${_currentRange.start.round()}'),
                Text('${_currentRange.end.round()}'),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
