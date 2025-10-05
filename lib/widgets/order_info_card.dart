import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kitchenoperations/widgets/material_requirement_table.dart';

class OrderInfoCard extends StatefulWidget {
  const OrderInfoCard({super.key});

  @override
  State<OrderInfoCard> createState() => _OrderInfoCardState();
}

class _OrderInfoCardState extends State<OrderInfoCard> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.5),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                border: Border.all(
                  color: Color.fromARGB(255, 208, 213, 221),
                ),
              ),
              width: 400,
              child: Column(
                children: [
                  _orderStatusRow(),
                  AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: expanded
                        ? Column(
                            children: [
                              Divider(
                                color: Color.fromARGB(255, 233, 237, 243),
                              ),
                              MaterialRequirementTable(),
                            ],
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 27,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  expanded = !expanded;
                });
              },
              child: AnimatedRotation(
                turns: expanded ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      expanded = !expanded;
                    });
                  },
                  child: SvgPicture.asset(
                    'assets/icons/dropdownicon.svg',
                    width: 25,
                    height: 25,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _orderStatusRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        width: 400,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildInfoColumn('Order Id', '10098'),
                _verticalDivider(),
                _buildInfoColumn('Room', 'A-101'),
                _verticalDivider(),
                _buildInfoColumn('Order Status', 'Preparing'),
                _verticalDivider(),
                _buildInfoColumn('Timer', '29:38'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String title, String value) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey.shade300,
    );
  }
}
