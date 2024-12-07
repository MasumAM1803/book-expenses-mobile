import 'dart:math';

import 'package:book_expenses/models/dashboard_transaction_vo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool _isHide = false;

  void _toggleVisibility() {
    setState(() {
      _isHide = !_isHide;
    });
  }

  final List<DashboardTransactionVO> dummyData = [
    DashboardTransactionVO(id: 1, monthId: 1, monthName: 'Januari', passiveIncome: 999999, extraIncome: 0, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 2, monthName: 'Februari', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 3, monthName: 'Maret', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 4, monthName: 'April', passiveIncome: 999999, extraIncome: 0, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 5, monthName: 'Mei', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 6, monthName: 'Juni', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 7, monthName: 'Juli', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 8, monthName: 'Agustus', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 9, monthName: 'September', passiveIncome: 999999, extraIncome: 0, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 10, monthName: 'Oktober', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 11, monthName: 'November', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999),
    DashboardTransactionVO(id: 1, monthId: 12, monthName: 'Desember', passiveIncome: 999999, extraIncome: 999999, totalOutcome: 999999, statusOutcome: true, saving: 999999, banking: 999999)
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        const Icon(
                          CupertinoIcons.person_alt,
                          color: Colors.white,
                        ),
                      ],
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        Text(
                          "Abdul M",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(CupertinoIcons.settings),
                ),
              ],
            ),
            const SizedBox(
              height: 20.0,
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width / 2,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xff05395a),
                      Color(0xFF288CCD),
                      Color(0xca3c7baf),
                    ],
                    transform: const GradientRotation(pi / 4),
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Colors.grey.shade300,
                      offset: const Offset(5, 5),
                    )
                  ]),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Total Balance",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const Text(
                    'Rp 999.999.999',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 20,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //income row
                        Row(
                          children: [
                            Container(
                              width: 25,
                              height: 25,
                              decoration: const BoxDecoration(
                                color: Colors.white30,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(
                                  CupertinoIcons.arrow_up,
                                  size: 12,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Income",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _toggleVisibility,  // Toggle visibility when tapped
                                  child: Text(
                                    _isHide ? 'Rp 999.999.999' : '*' * 8,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            /*IconButton(
                              icon: Icon(
                                _isHide ? Icons.visibility : Icons.visibility_off, // Change icon based on visibility state
                                size: 18,
                                color: Colors.white,
                              ),
                              onPressed: _toggleVisibility, // Toggle the password visibility
                            ),*/
                          ],
                        ),
                        //expense row
                        Row(
                          children: [
                            Container(
                              width: 25,
                              height: 25,
                              decoration: const BoxDecoration(
                                color: Colors.white30,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(
                                  CupertinoIcons.arrow_down,
                                  size: 12,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Expense",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Rp 999.999.99',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Transactions of the Year",
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "View All",
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.outline,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: dummyData.length,
                itemBuilder: (context, int i) {
                  DashboardTransactionVO dashboardTransactionVO = dummyData[i];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: dashboardTransactionVO.statusOutcome ? Colors.white : Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${dashboardTransactionVO.monthName}",
                              style: TextStyle(
                                fontSize: 14,
                                color:
                                Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 25,
                                      height: 25,
                                      decoration: const BoxDecoration(
                                        color: Colors.white30,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          CupertinoIcons.arrow_down,
                                          size: 16,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      'Rp ${NumberFormat('#,##0', 'id_ID').format(dashboardTransactionVO.totalOutcome)}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color:
                                        Theme.of(context).colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 25,
                                      height: 25,
                                      decoration: const BoxDecoration(
                                        color: Colors.white30,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          CupertinoIcons.money_dollar_circle_fill,
                                          size: 18,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      'Rp ${NumberFormat('#,##0', 'id_ID').format(dashboardTransactionVO.banking)}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color:
                                        Theme.of(context).colorScheme.outline,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                dashboardTransactionVO.extraIncome > 0 ?
                                  Row(
                                    children: [
                                      Container(
                                        width: 25,
                                        height: 25,
                                        decoration: const BoxDecoration(
                                          color: Colors.white30,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            IconData(0xea8e, fontFamily: 'MaterialIcons'),
                                            size: 18,
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Text(
                                        'Rp ${NumberFormat('#,##0', 'id_ID').format(dashboardTransactionVO.extraIncome)}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color:
                                          Theme.of(context).colorScheme.outline,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  )
                                : Container(),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        )
      ),
    );
  }
}