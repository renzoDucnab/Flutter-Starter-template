import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String? label;
  final T? value;
  final List<T> items;
  final ValueChanged<T?>? onChanged;
  final ValueChanged<List<T>>? onChangedMulti;
  final List<T>? selectedItems;
  final bool isFullWidth;
  final bool isSearch;
  final bool isMultiSelect;

  const CustomDropdown({
    super.key,
    this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.selectedItems,
    this.onChangedMulti,
    this.isFullWidth = false,
    this.isSearch = false,
    this.isMultiSelect = false,
  });

  @override
  Widget build(BuildContext context) {
    final dropdown =
        isMultiSelect
            ? DropdownSearch<T>.multiSelection(
              items: items,
              selectedItems: selectedItems ?? [],
              onChanged: onChangedMulti,
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  labelText: label,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              popupProps: PopupPropsMultiSelection.menu(
                showSearchBox: isSearch,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                  ),
                ),
              ),
            )
            : isSearch
            ? DropdownSearch<T>(
              items: items,
              selectedItem: value,
              onChanged: onChanged,
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  labelText: label,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              popupProps: PopupProps.menu(
                showSearchBox: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    hintText: "Search...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                  ),
                ),
              ),
            )
            : DropdownButtonFormField<T>(
              value: value,
              items:
                  items
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(e.toString()),
                        ),
                      )
                      .toList(),
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: label,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            );

    return isFullWidth
        ? SizedBox(width: double.infinity, child: dropdown)
        : dropdown;
  }
}
