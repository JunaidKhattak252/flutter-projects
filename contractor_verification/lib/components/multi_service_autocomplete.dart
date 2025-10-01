import 'package:flutter/material.dart';

class MultiServiceAutocomplete extends StatefulWidget {
  final List<String> initialServices;
  final void Function(List<String>) onChanged;
  final List<String> options; // 👈 dynamic options

  const MultiServiceAutocomplete({
    super.key,
    this.initialServices = const [],
    required this.onChanged,
    required this.options, // 👈 pass list from outside
  });

  @override
  State<MultiServiceAutocomplete> createState() =>
      _MultiServiceAutocompleteState();
}

class _MultiServiceAutocompleteState extends State<MultiServiceAutocomplete> {
  final List<String> _selectedServices = [];
  TextEditingController? _autocompleteController;

  @override
  void initState() {
    super.initState();
    _selectedServices.addAll(widget.initialServices);
  }

  void _addService(String service, TextEditingController? controller) {
    final trimmed = service.trim();
    if (trimmed.isEmpty) return;

    if (_selectedServices.length >= 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You can select up to 5 items only")),
      );
      controller?.clear();
      return;
    }

    if (!_selectedServices.contains(trimmed)) {
      setState(() {
        _selectedServices.add(trimmed);
      });
      widget.onChanged(_selectedServices);
    }
    controller?.clear();
  }

  void _removeService(String service) {
    setState(() {
      _selectedServices.remove(service);
    });
    widget.onChanged(_selectedServices);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              final q = textEditingValue.text.trim().toLowerCase();
              if (q.isEmpty) return const Iterable<String>.empty();
              return widget.options.where(
                // 👈 dynamic list
                (service) => service.toLowerCase().contains(q),
              );
            },
            onSelected: (selection) {
              _addService(selection, _autocompleteController);
            },
            fieldViewBuilder:
                (context, textEditingController, focusNode, onFieldSubmitted) {
                  _autocompleteController = textEditingController;

                  return TextFormField(
                    controller: textEditingController,
                    focusNode: focusNode,
                    decoration: const InputDecoration(
                      hintText: "Select up to 5 services/jobs",
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        _addService(value, textEditingController);
                      }
                    },
                  );
                },
            optionsViewBuilder: (context, onSelected, options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: 200,
                      maxWidth: 400,
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        final option = options.elementAt(index);
                        return ListTile(
                          title: Text(option),
                          onTap: () {
                            onSelected(option);
                          },
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _selectedServices
                .map(
                  (service) => Chip(
                    label: Text(service),
                    deleteIcon: const Icon(Icons.close, size: 18),
                    onDeleted: () => _removeService(service),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
