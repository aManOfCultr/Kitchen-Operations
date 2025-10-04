import 'package:flutter/material.dart';

class SelectionChip extends StatefulWidget {
  const SelectionChip({
    super.key,
    required this.title,
    required this.isSelected,
  });
  final String title;
  final bool isSelected;

  @override
  State<SelectionChip> createState() => _SelectionChipState();
}

class _SelectionChipState extends State<SelectionChip> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: widget.isSelected
          ? ShapeDecoration(
              color: Color.fromARGB(225, 29, 25, 41),
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  width: 1,
                  color: Color.fromARGB(225, 208, 213, 221),
                ),
                borderRadius: BorderRadius.circular(100),
              ),
            )
          : ShapeDecoration(
              color: Color.fromARGB(225, 247, 247, 248),
              // color: themeChange.getThem()
              //     ? AppThemeData.grey800
              //     : AppThemeData.grey100,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                    width: 1, color: Color.fromARGB(225, 208, 213, 223)),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
      child: Text(
        widget.title,
        style: TextStyle(
          color: widget.isSelected ? Colors.white : Colors.black,
          fontSize: 16,
          fontWeight: true ? FontWeight.w500 : FontWeight.w400,
        ),
      ),
    );
  }
}
