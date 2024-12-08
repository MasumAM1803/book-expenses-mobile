import 'package:book_expenses/models/category_vo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<CategoryVO> categoryDummyData = [
    CategoryVO(id: 1, categoryName: "Primary"),
    CategoryVO(id: 2, categoryName: "Consumption"),
    CategoryVO(id: 3, categoryName: "Medical & Healthcare"),
    /*CategoryVO(id: 4, categoryName: "Personal Spending"),
    CategoryVO(id: 5, categoryName: "Utilities"),
    CategoryVO(id: 6, categoryName: "Recreation & Entertainment"),
    CategoryVO(id: 7, categoryName: "Miscellaneous"),*/
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Transactions",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(CupertinoIcons.settings),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),
            /*Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(12, 20, 12, 12),
                child: Text("chart in here"),
              ),
            ),*/
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: _buildColumns(categoryDummyData),
                    rows: [
                      DataRow(cells: [
                        DataCell(Text('Row 1, Column 1')),
                        DataCell(Text('Row 1, Column 2')),
                        DataCell(Text('Row 1, Column 3')),
                        DataCell(Text('Row 1, Column 1')),
                        DataCell(Text('Row 1, Column 2')),
                        DataCell(Text('Row 1, Column 3')),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('Row 2, Column 1')),
                        DataCell(Text('Row 2, Column 2')),
                        DataCell(Text('Row 2, Column 3')),
                        DataCell(Text('Row 2, Column 1')),
                        DataCell(Text('Row 2, Column 2')),
                        DataCell(Text('Row 2, Column 3')),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('Row 3, Column 1')),
                        DataCell(Text('Row 3, Column 2')),
                        DataCell(Text('Row 3, Column 3')),
                        DataCell(Text('Row 3, Column 1')),
                        DataCell(Text('Row 3, Column 2')),
                        DataCell(Text('Row 3, Column 3')),
                      ]),
                    ],
                  )
                )
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<DataColumn> _buildColumns(List<CategoryVO> datas) {
    return datas.expand((column) {
      // For each category, create two columns: one for category name and one for amount
      return [
        DataColumn(label: Text(column.categoryName)),
        DataColumn(label: Text("Amount")),
      ];
    }).toList();
  }

  List<DataRow> _buildRows(List<CategoryVO> datas) {
    return datas.map((row) {
      return DataRow(
        cells: [
          DataCell(Text(row.id.toString())),
          DataCell(Text(row.categoryName)),
        ],
      );
    }).toList();
  }
}