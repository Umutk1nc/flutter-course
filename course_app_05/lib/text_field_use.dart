import 'package:flutter/material.dart';

class TextFieldUse extends StatelessWidget {
  const TextFieldUse({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.search,
            maxLength: 30,
            maxLines: 1,
            cursorColor: Colors.red,
            readOnly: false,
            decoration: const InputDecoration(
              labelText: 'Enter number',
              hintText: 'Type here',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}