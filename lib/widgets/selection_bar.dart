import 'package:flutter/material.dart';
import 'package:kitchenoperations/widgets/selection_chip.dart';

class SelectionBar extends StatefulWidget {
  const SelectionBar({super.key});

  @override
  State<SelectionBar> createState() => _SelectionBarState();
}

class _SelectionBarState extends State<SelectionBar> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12.5, 0, 12.5, 0),
        child: Row(
          children: <Widget>[
            SelectionChip(
              isSelected: true,
              title: "Schedule",
            ),
            SizedBox(
              width: 8,
            ),
            SelectionChip(
              isSelected: false,
              title: "Live Orders",
            ),
            SizedBox(
              width: 8,
            ),
            SelectionChip(
              isSelected: false,
              title: "Shelf Items",
            ),
            SizedBox(
              width: 8,
            ),
            SelectionChip(
              isSelected: false,
              title: "Prepared Items",
            ),
            SizedBox(
              width: 8,
            ),
            SelectionChip(
              isSelected: false,
              title: "Leftovers",
            ),
          ],
        ),
      ),
    );
  }
}
