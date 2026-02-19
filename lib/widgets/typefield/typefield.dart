// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:skindle/views/home/skindle_page.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class TypeField extends StatefulWidget {
  final Function(String) onAddToList;

  const TypeField({super.key, required this.onAddToList});

  @override
  State<TypeField> createState() => _TypeFieldExampleState();
}

class _TypeFieldExampleState extends State<TypeField> {
  late TextEditingController _controller = TextEditingController();
  late FocusNode _focusNode;

  //List of skin names
  List<String> hints = ['AWP | Asiimov', 'Desert Ealge | Blaze', 'Hint3'];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: TextField(
        autofillHints: [AutofillHints.username],
        focusNode: _focusNode,
        autofocus: true,
        controller: _controller,
        cursorColor: c1,
        obscureText: false,
        style: TextStyle(fontSize: 21, height: 1.7, color: c1),
        decoration: InputDecoration(
          filled: true,
          fillColor: c2,
          border: OutlineInputBorder(),
          labelText: 'Guess the skin...',
        ),
        onSubmitted: (String value) async {
          await callApi();
          print("joo");
          String inputText = _controller.text;
          widget.onAddToList(inputText);
          _controller.clear();
          _focusNode.requestFocus();
        },
      ),
    );
  }
}
