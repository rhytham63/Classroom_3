import 'package:classwork_3/pages/bottom_page/area_of_circle_page.dart';
import 'package:classwork_3/pages/bottom_page/arithmetic_page.dart';
import 'package:classwork_3/pages/bottom_page/simple_interest_page.dart';
import 'package:classwork_3/pages/bottom_page/student_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AreaOfCirclePage(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailPage(),
  ];

  final List<String> _titles = [
    'Area of Circle',
    'Arithmetic',
    'Simple Interest',
    'Student Details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle Area',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Simple Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Student Details',
          ),
        ],
      ),
    );
  }
}
