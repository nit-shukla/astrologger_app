// skill_multi_select_dropdown.dart

import 'package:flutter/material.dart';
import 'package:multi_dropdown/multiselect_dropdown.dart';

class SkillMultiSelectDropdown extends StatefulWidget {
  final String hintText;
  final List<String> items;
  final List selectedItems;
  final ValueChanged<List<String>> onChanged;

  const SkillMultiSelectDropdown({
    super.key,
    required this.hintText,
    required this.items,
    required this.selectedItems,
    required this.onChanged,
  });

  @override
  State<SkillMultiSelectDropdown> createState() => _SkillMultiSelectDropdownState();
}

class _SkillMultiSelectDropdownState extends State<SkillMultiSelectDropdown> {
  late MultiSelectController multiSelectController;

  @override
  void initState() {
    super.initState();
    multiSelectController = MultiSelectController(
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiSelectDropDown(
      controller: multiSelectController,
      hint: widget.hintText,
      borderRadius: 8.0,
   
      // borderColor: Colors.grey.shade400,
      maxItems: widget.items.length,
      selectionType: SelectionType.multi,
      dropdownHeight: 300,
      optionTextStyle: const TextStyle(fontSize: 16),
      selectedOptionIcon: const Icon(Icons.check_circle),
        selectedOptions: widget.selectedItems
            .map((e) => ValueItem<String>(label: e, value: e))
            .toList(),

      borderWidth: 0,
      chipConfig: const ChipConfig(
        wrapType: WrapType.wrap,
      ),
      options: widget.items
          .map((e) => ValueItem(label: e, value: e))
          .toList(),
      onOptionSelected: (List<ValueItem> selectedOptions) {
        final newSelected = selectedOptions.map((e) => e.value.toString()).toList();
        widget.onChanged(newSelected);
      },
      onOptionRemoved: (index, option) {
        final updatedList = List<String>.from(widget.selectedItems);
        if (index >= 0 && index < updatedList.length) {
          updatedList.remove(option.value.toString());
          setState(() {
            widget.onChanged(updatedList);
            
          });
        }
      },
    );
  }
}
