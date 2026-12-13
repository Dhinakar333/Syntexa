import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/sandbox/sandbox_bloc.dart';
import '../../blocs/sandbox/sandbox_event.dart';

class ToggleControl extends StatelessWidget {
  final String propertyName;
  final bool currentValue;

  const ToggleControl({
    super.key,
    required this.propertyName,
    required this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            propertyName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Switch(
            value: currentValue,
            onChanged: (value) {
              context.read<SandboxBloc>().add(
                PropertyChanged(propertyName, value),
              );
            },
          ),
        ],
      ),
    );
  }
}
