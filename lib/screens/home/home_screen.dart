import 'dart:math';

import 'package:book_expenses/screens/expenses/add_screen.dart';
import 'package:book_expenses/screens/home/main_screen.dart';
import 'package:book_expenses/screens/expenses/expenses_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  late Color selectedItem = Colors.blue;
  Color unselectedItem = Colors.grey;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xEAEEEEFA),
      // appBar: AppBar(),
      // bottomNavBar
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
        child: BottomNavigationBar(
            onTap: (value) {
              setState(() {
                index = value;
              });
              // print(value);
            },
            // backgroundColor: Colors.white,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 3,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  CupertinoIcons.home,
                  color: index == 0 ? selectedItem : unselectedItem,
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  CupertinoIcons.graph_square_fill,
                  color: index == 1 ? selectedItem : unselectedItem,
                ),
                label: "Stats",
              ),
            ]),
      ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () async {
          //var newExpense = await Navigator.push(
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const AddScreen();
              }
            ),
          );
          /*if (newExpense != null) {
            setState(() {
              state.expenses.insert(0, newExpense);
            });
          }*/
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Color(0x023e8aFF),
                Color(0x0A85EDFF),
                Color(0xcaf0f8FF),
              ],
              transform: const GradientRotation(pi / 4),
            ),
          ),
          child: const Icon(CupertinoIcons.add),
        ),
      ),
      body: index == 0 ? MainScreen() : ExpensesScreen(),
    );
  }
}
