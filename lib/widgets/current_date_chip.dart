import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class CurrentDateChip extends StatefulWidget {
  const CurrentDateChip({
    super.key,
  });

  @override
  State<CurrentDateChip> createState() => _CurrentDateChipState();
}

class _CurrentDateChipState extends State<CurrentDateChip> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: ShapeDecoration(
        color: Color.fromARGB(255, 255, 255, 255),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1,
            color: Color.fromARGB(255, 239, 239, 240),
          ),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: SvgPicture.asset(
              'assets/icons/calander.svg',
              width: 16,
              height: 16,
            ),
          ),
          Text(
            DateFormat('dd-MM-yyyy').format(DateTime.now()),
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
