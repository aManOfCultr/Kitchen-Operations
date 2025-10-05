import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kitchenoperations/widgets/current_date_chip.dart';
import 'package:kitchenoperations/widgets/order_info_card.dart';
import 'package:kitchenoperations/widgets/selection_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});
  final String title;

  @override
  State<HomeScreen> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomeScreen> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(
          widget.title,
          style: TextStyle(height: 1),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
              50), // adjust height to your SelectionBar's height
          child: SelectionBar(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SelectionBar(),
            CurrentDateChip(),
            OrderInfoCard(),
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Color(0xFFE5E7EB), // light grey
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          elevation: 8,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          enableFeedback: false,
          backgroundColor:
              Theme.of(context).bottomNavigationBarTheme.backgroundColor,
          selectedLabelStyle:
              Theme.of(context).bottomNavigationBarTheme.selectedLabelStyle,
          onTap: (int index) {
            _incrementCounter(); // or whatever logic you want
          },
          currentIndex: 3,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/dashboardicon.svg',
                width: 22,
                height: 22,
              ),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/prepareOrdersIcon.svg',
                width: 22,
                height: 22,
              ),
              label: 'Prepare Orders',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/takeOrdersIcon.svg',
                width: 22,
                height: 22,
              ),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/kitchenOperationsIcon.svg',
                width: 22,
                height: 22,
              ),
              label: 'Dashboard',
            ),
          ],
        ),
      ),
    );
  }
}
