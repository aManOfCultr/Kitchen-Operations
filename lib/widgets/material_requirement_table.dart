import 'package:flutter/material.dart';

class MaterialRequirementTable extends StatefulWidget {
  const MaterialRequirementTable({super.key});

  @override
  State<MaterialRequirementTable> createState() =>
      _MaterialRequirementTableState();
}

class _MaterialRequirementTableState extends State<MaterialRequirementTable> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            width: 400,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn("item name"),
                    _verticalDivider(),
                    _buildInfoColumn("Quantity"),
                    _verticalDivider(),
                    _buildInfoColumn("Assingned"),
                    _verticalDivider(),
                    _buildInfoColumn("Status"),
                  ],
                ),
                Column(
                  children: [
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                      },
                      children: [
                        TableRow(
                          children: [
                            _buildBodyCell("Butter Chicken"),
                            _buildBodyCell("2 × 500g", isBold: true),
                            _buildBodyCell("Rahul K."),
                            _buildBodyCell("Prepared"),
                          ],
                        ),
                      ],
                    ),
                    Divider(thickness: 1, height: 10),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                      },
                      children: [
                        TableRow(
                          children: [
                            _buildBodyCell("Butter Chicken"),
                            _buildBodyCell("2 × 500g", isBold: true),
                            _buildBodyCell("Rahul K."),
                            _buildBodyCell("Prepared"),
                          ],
                        ),
                      ],
                    ),
                    Divider(thickness: 1, height: 10),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                      },
                      children: [
                        TableRow(
                          children: [
                            _buildBodyCell("Butter Chicken"),
                            _buildBodyCell("2 × 500g", isBold: true),
                            _buildBodyCell("Rahul K."),
                            _buildBodyCell("Prepared"),
                          ],
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoColumn(String title) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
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
          // SizedBox(height: 4),
          //
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 11,
      width: 1,
      color: Colors.grey.shade300,
    );
  }

  TableRow _buildItemRow(
      String name, String qty, String assigned, String status,
      {bool isAssign = false}) {
    return TableRow(
      children: [
        _buildBodyCell(name),
        _buildBodyCell(qty, isBold: true),
        _buildBodyCell(
          assigned,
          isLink: isAssign,
        ),
        _buildBodyCell(status),
      ],
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }

  Widget _buildBodyCell(String text,
      {bool isBold = false, bool isLink = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: isBold ? 16 : 14,
          fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
          color: isLink ? Colors.green : Colors.black87,
          decoration: isLink ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );
  }
}
