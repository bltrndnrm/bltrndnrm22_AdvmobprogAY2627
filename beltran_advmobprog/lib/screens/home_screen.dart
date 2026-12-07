import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';
import 'cart_screen.dart';
import 'product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _cartOpened = false;

  @override
  Widget build(BuildContext context) {
    final isCartTab = _selectedIndex == 1;
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        backgroundColor: isCartTab ? const Color(0xFF35418B) : null,
        foregroundColor: isCartTab ? Colors.white : null,
        titleTextStyle: isCartTab
            ? Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: Colors.white)
            : null,
        actionsIconTheme:
            isCartTab ? const IconThemeData(color: Colors.white) : null,
        title: _selectedIndex == 0
            ? Image.asset('assets/images/nubdexchange_logo.png',
                height: 36.h, semanticLabel: 'NU BD Exchange')
            : CustomText(text: isCartTab ? 'Cart' : 'Profile', fontSize: 20.sp),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const ProductScreen(),
          if (_cartOpened) const CartScreen() else const SizedBox.shrink(),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(child: Icon(Icons.person)),
                SizedBox(height: 8),
                Text('Guest'),
              ],
            ),
          ),
        ],
      ),
      // Enhancement 2: Move chat to a FAB and hide it on the cart tab.
      floatingActionButton: _selectedIndex == 1
          ? null
          : FloatingActionButton(
              tooltip: 'Chat',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: const Text('Chat')),
                    body: const Center(child: Text('No conversations yet.')),
                  ),
                ),
              ),
              child: const Icon(Icons.chat),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) => setState(() {
          _selectedIndex = index;
          if (index == 1) _cartOpened = true;
        }),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shop_2), label: 'Shop'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
