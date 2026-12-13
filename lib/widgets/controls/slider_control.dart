import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/sandbox/sandbox_bloc.dart';
import '../../blocs/sandbox/sandbox_event.dart';

class SliderControl extends StatelessWidget {
  final String propertyName;
  final double currentValue;
  final double min;
  final double max;

  const SliderControl({
    super.key,
    required this.propertyName,
    required this.currentValue,
    required this.min,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              propertyName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(currentValue.toStringAsFixed(1)),
          ],
        ),
        Slider(
          value: currentValue,
          min: min,
          max: max,
          onChanged: (value) {
            context.read<SandboxBloc>().add(
              PropertyChanged(propertyName, value),
            );
          },
        ),
      ],
    );
  }
}
