import 'package:flutter/material.dart';
import 'package:skindle/classes/player.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class SearchTextField extends StatefulWidget {
  final Function(String) onSubmitted;
  final List<Player> lista;

  const SearchTextField(
      {super.key,
      required this.onSubmitted,
      required this.lista}); // Require the callback

  @override
  State<StatefulWidget> createState() {
    return SearchTextFieldState();
  }
}

class SearchTextFieldState extends State<SearchTextField> {
  // Controllers and FocusNode
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode(); // Add FocusNode

  //List of skin names

  final List<String> _kOptions = <String>[];

  @override
  void initState() {
    print("Loading the players in initState");
    super.initState();
    print(widget.lista.length);
    for (Player player in widget.lista) {
      _kOptions.add(player.name.toString());
    }
    _kOptions.sort();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(
          Icons.search,
          color: _textController.text.isNotEmpty
              ? Colors.lightBlueAccent
              : Colors.grey,
        ),
        const SizedBox(
          width: 10,
        ),
        Flexible(
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (textEditingValue.text.isEmpty) {
                return const Iterable<String>.empty();
              }
              // Filter suggestions based on input
              return _kOptions.where((String option) {
                return option
                    .toLowerCase()
                    .contains(textEditingValue.text.toLowerCase());
              });
            },
            fieldViewBuilder: (BuildContext context,
                TextEditingController textEditingController,
                FocusNode focusNode,
                VoidCallback onFieldSubmitted) {
              // Use the same _textController in the field view
              textEditingController.text = _textController.text;
              return TextField(
                controller: textEditingController,
                focusNode: focusNode,
                onSubmitted: (text) {
                  widget.onSubmitted(text); // Pass data back
                  setState(() {
                    _textController.clear(); // Clear input
                    _focusNode.requestFocus(); // Refocus
                  });
                },
                decoration: InputDecoration(hintText: 'Search Players'),
              );
            },
            onSelected: (String selection) {
              // Handle selection from dropdown
              widget.onSubmitted(selection);
              setState(() {
                _textController.clear(); // Clear input after selection
                _focusNode.requestFocus(); // Refocus
              });
            },
          ),
        ),
        _textController.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear),
                onPressed: () {
                  setState(() {
                    _textController.clear(); // Clear input
                    _focusNode.requestFocus(); // Re-focus after clearing
                  });
                })
            : Container(
                height: 0.0,
              )
      ],
    );
  }

  @override
  void dispose() {
    // Dispose controllers and focus nodes
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}
