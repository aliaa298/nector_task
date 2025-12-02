import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/home_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';

class Bottom_navigator_bar extends StatefulWidget {
  const Bottom_navigator_bar({super.key});

  @override
  State<Bottom_navigator_bar> createState() => _Bottom_navigator_barState();
}

class _Bottom_navigator_barState extends State<Bottom_navigator_bar> {
  int selected_index = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selected_index,
      onTap: (value) {
        setState(() {
          selected_index = value;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screans[selected_index]),
          );
        });
      },
      selectedItemColor: AppColors.primarycolor,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.black,

      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.store_outlined),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search, color: Colors.black, size: 30),
          label: 'Explore',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.shopping_cart_outlined,
            color: Colors.black,
            size: 30,
          ),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.favorite_outline_sharp,
            color: Colors.black,
            size: 30,
          ),
          label: 'Favourite',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_2_outlined, color: Colors.black, size: 30),
          label: 'Account',
        ),
      ],
    );
  }
}
