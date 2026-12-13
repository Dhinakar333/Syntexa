import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/sandbox/sandbox_bloc.dart';
import '../../blocs/sandbox/sandbox_event.dart';

class CustomTextInputControl extends StatelessWidget {
  final String propertyName;
  final String currentValue;

  const CustomTextInputControl({
    super.key,
    required this.propertyName,
    required this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            propertyName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: currentValue,
            onChanged: (value) {
              context.read<SandboxBloc>().add(
                PropertyChanged(propertyName, value),
              );
            },
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }
}
