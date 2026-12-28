// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../classes/player.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class SmartFieldPlayer extends StatefulWidget {
  final Function(String) onAddToList;
  final List<Player> lista;

  const SmartFieldPlayer(
      {super.key, required this.onAddToList, required this.lista});

  @override
  State<SmartFieldPlayer> createState() => _SmartFieldPlayerExampleState();
}

class _SmartFieldPlayerExampleState extends State<SmartFieldPlayer> {
  final TextEditingController _controller = TextEditingController();
  late FocusNode _focusNode;

  //List of skin names

  final List<String> _kOptions = <String>[];

  @override
  void initState() {
    _focusNode = FocusNode();
    print("initstate textfield player");
    super.initState();
    print(widget.lista.length);
    for (Player player in widget.lista) {
      _kOptions.add(player.name.toString());
    }
    _kOptions.sort();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _focusNode.dispose();
  }

  void clearInput() {
    Future.delayed(Duration(milliseconds: 100), () {
      setState(() {
        _controller.clear();
        _focusNode.unfocus();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      //height: 10,
      child: KeyboardListener(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: (event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.enter) {
            print("Keydown");
          }
        },
        child: Autocomplete<String>(
          //optionsMaxHeight: 310,
          optionsBuilder: (TextEditingValue controller) {
            if (controller.text == '') {
              return const Iterable<String>.empty();
            }
            List<String> inputWords = controller.text.toLowerCase().split(' ');
            return _kOptions.where((String option) {
              String optionLower = option.toLowerCase();
              return inputWords.every((word) => optionLower.startsWith(word));
            });
          },

          optionsViewBuilder: (context, onSelected, options) =>
              _OptionsList(options: options, onSelected: onSelected),
          fieldViewBuilder: (BuildContext context,
              TextEditingController textEditingController,
              FocusNode focusNode,
              VoidCallback onFieldSubmitted) {
            textEditingController.text = _controller.text;
            return TextField(
              controller: textEditingController,
              cursorColor: c1,
              style: TextStyle(
                color: c1,
                fontFamily: 'Noto',
                fontWeight: FontWeight.bold,
              ),

              //textAlignVertical: TextAlignVertical(y: 0),
              focusNode: focusNode,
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
                labelText: 'Guess the player...',
              ),
              onSubmitted: (text) {
                List<String> inputWords =
                    textEditingController.text.toLowerCase().split(' ');
                final matchingOptions = _kOptions.where((String option) {
                  String optionLower = option.toLowerCase();
                  return inputWords
                      .every((word) => optionLower.startsWith(word));
                });
                if (matchingOptions.isNotEmpty) {
                  // Automatically select the first option if any match
                  widget.onAddToList(matchingOptions.first);
                  _kOptions
                      .removeWhere((item) => item == matchingOptions.first);
                  setState(() {
                    _controller.clear(); // Clear input
                    focusNode.requestFocus(); // Refocus
                  });
                }
              },
            );
          },
          onSelected: (String valinta) async {
            debugPrint('You just selected $valinta');
            widget.onAddToList(valinta);

            _kOptions.removeWhere((item) => item == valinta);
            setState(() {
              _controller.clear();
            });
          },
        ),
      ),
    );
  }
}

/// The suggestions under the text field. It owns its scroll controller, so the
/// scrollbar and the list are always connected to each other.
class _OptionsList extends StatefulWidget {
  final Iterable<String> options;
  final ValueChanged<String> onSelected;

  const _OptionsList({required this.options, required this.onSelected});

  @override
  State<_OptionsList> createState() => _OptionsListState();
}

class _OptionsListState extends State<_OptionsList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topLeft,
        child: Material(
          color: c2,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(10), top: Radius.circular(10)),
          ),
          child: ConstrainedBox(
            // As tall as its rows, and scrolls past the maximum height
            constraints: const BoxConstraints(
                minWidth: 300, maxWidth: 300, maxHeight: 312),
            child: RawScrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              thumbColor: c1,
              interactive: true,
              thickness: 10,
              radius: const Radius.circular(5),
              // Hide the default grey scrollbar shown on desktop and web
              child: ScrollConfiguration(
                behavior:
                    ScrollConfiguration.of(context).copyWith(scrollbars: false),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.zero,
                  itemCount: widget.options.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = widget.options.elementAt(index);
                    return InkWell(
                      onTap: () => widget.onSelected(option),
                      child: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: Text(option,
                            style: TextStyle(
                              color: c1,
                              fontFamily: 'Noto',
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ));
  }
}
