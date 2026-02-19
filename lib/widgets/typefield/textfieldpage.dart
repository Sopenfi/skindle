import 'package:flutter/material.dart';

class TextFieldWithSuggestions extends StatefulWidget {
  final List<String> options; // List of suggestions
  final Function(String) onInputChanged; // Callback for input change

  const TextFieldWithSuggestions({
    Key? key,
    required this.options,
    required this.onInputChanged,
  }) : super(key: key);

  @override
  _TextFieldWithSuggestionsState createState() =>
      _TextFieldWithSuggestionsState();
}

class _TextFieldWithSuggestionsState extends State<TextFieldWithSuggestions> {
  final TextEditingController _controller = TextEditingController();
  List<String> filteredOptions = [];

  @override
  void initState() {
    super.initState();
    filteredOptions = widget.options;
  }

  void _filterOptions(String query) {
    setState(() {
      filteredOptions = widget.options
          .where((option) => option
              .toLowerCase()
              .contains(query.toLowerCase())) // Filter matches
          .toList();
    });

    widget.onInputChanged(query); // Update parent with input
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Text Field
        TextField(
          controller: _controller,
          onChanged: _filterOptions,
          decoration: const InputDecoration(
            labelText: 'Type something...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        // Suggestions List
        Expanded(
          child: SizedBox(
            height: 100, // Constrain the height
            child: ListView.builder(
              itemCount: filteredOptions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(filteredOptions[index]),
                  onTap: () {
                    _controller.text = filteredOptions[index];
                    _filterOptions(filteredOptions[index]);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
