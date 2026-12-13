import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/sandbox/sandbox_bloc.dart';
import '../../blocs/sandbox/sandbox_event.dart';

class DropdownControl extends StatelessWidget {
  final String propertyName;
  final String currentValue;
  final List<String> options;

  const DropdownControl({
    super.key,
    required this.propertyName,
    required this.currentValue,
    required this.options,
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: currentValue,
                items: options.map((option) {
                  return DropdownMenuItem(value: option, child: Text(option));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    context.read<SandboxBloc>().add(
                      PropertyChanged(propertyName, value),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
