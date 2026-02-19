// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:math';

import 'package:flutter/material.dart';

import '../../classes/skin.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class SmartField extends StatefulWidget {
  final Function(String) onAddToList;
  final List<Skin> lista;

  const SmartField({super.key, required this.onAddToList, required this.lista});

  @override
  State<SmartField> createState() => _SmartFieldExampleState();
}

class _SmartFieldExampleState extends State<SmartField> {
  late TextEditingController _controller = TextEditingController();
  late FocusNode _focusNode;

  //List of skin names

  final List<String> _kOptions = <String>[];

  @override
  void initState() {
    _controller = TextEditingController();
    _focusNode = FocusNode();
    print("initstate");
    super.initState();
    print(widget.lista.length);
    for (Skin skin in widget.lista) {
      _kOptions.add(skin.name.toString());
    }
    _kOptions.sort();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      //height: 10,
      child: Autocomplete<String>(
          //optionsMaxHeight: 310,
          optionsBuilder: (TextEditingValue controller) {
            if (controller.text == '') {
              return const Iterable<String>.empty();
            }
            List<String> inputWords = controller.text.toLowerCase().split(' ');
            return _kOptions.where((String option) {
              String optionLower = option.toLowerCase();
              return inputWords.every((word) => optionLower.contains(word));
            });
          },
          onSelected: (String controller) async {
            debugPrint('You just selected $controller');

            widget.onAddToList(controller);

            _focusNode.requestFocus();
            _kOptions.removeWhere((item) => item == controller);
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
              alignment: Alignment.topLeft,
              child: Material(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(10), top: Radius.circular(10)),
                ),
                child: SizedBox(
                  height: min(options.length * 53.0,
                      6.0 * 52.0), // Scales with list size

                  width: 300,
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: options.length,
                    shrinkWrap: false,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return InkWell(
                        onTap: () => onSelected(option),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(option,
                              style: TextStyle(
                                fontFamily: 'Noto',
                                fontWeight: FontWeight.bold,
                              )),
                        ),
                      );
                    },
                  ),
                ),
              )),
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            return TextField(
                controller: controller,
                cursorColor: c1,
                style: TextStyle(
                  color: c1,
                  fontFamily: 'Noto',
                  fontWeight: FontWeight.bold,
                ),
                //textAlignVertical: TextAlignVertical(y: 0),
                focusNode: focusNode,
                onEditingComplete: onEditingComplete,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: c2,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: c1)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: c1)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: c1)),
                  labelText: 'Guess the skin...',
                ));
          }),
    );
  }
}
