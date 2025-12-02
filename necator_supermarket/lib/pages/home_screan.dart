import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/login_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';
import 'package:necator_supermarket/widgets/card_widget.dart';

class Home_screan extends StatelessWidget {
  const Home_screan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Column(
              children: [
                Image.asset('assets/images/carrotorange.png', height: 15),
                Text('Dhaka,Banassre'),
              ],
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                fillColor: Color(0xffF2F3F2),
                filled: true,
                hint: Text('Search Store'),
                prefix: Icon(Icons.search),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 10),
            Image.asset('assets/images/banner.png'),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Exclusive Offer',
                  style: TextStyle(
                    color: AppColors.textcolor,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Text(
                  'See all',
                  style: TextStyle(
                    color: AppColors.primarycolor,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            Container(
              height: 230,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Card_widget(
                    image: "assets/images/banana.png",
                    name: 'Organic Bananna',
                    weight: '7pcs ,Priceg',
                  ),
                  SizedBox(width: 10),
                  Card_widget(
                    image: "assets/images/apple.png",
                    name: 'Apple Red',
                    weight: '1kg,Priceg',
                  ),
                  SizedBox(width: 10),
                  Card_widget(
                    image: "assets/images/pepper.png",
                    name: 'Bell Peper red',
                    weight: '1kg,Priceg',
                  ),
                  SizedBox(width: 10),
                  Card_widget(
                    image: "assets/images/ginger.png",
                    name: 'Ginger',
                    weight: '1kg,Priceg',
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Best Sellings',
                  style: TextStyle(
                    color: AppColors.textcolor,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Text(
                  'See all',
                  style: TextStyle(
                    color: AppColors.primarycolor,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),

            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              children: [
                Card_widget(
                  image: "assets/images/banana.png",
                  name: 'Organic Bananna',
                  weight: '7pcs ,Priceg',
                ),

                Card_widget(
                  image: "assets/images/apple.png",
                  name: 'Apple Red',
                  weight: '1kg,Priceg',
                ),

                Card_widget(
                  image: "assets/images/pepper.png",
                  name: 'Bell Peper red',
                  weight: '1kg,Priceg',
                ),

                Card_widget(
                  image: "assets/images/ginger.png",
                  name: 'Ginger',
                  weight: '1kg,Priceg',
                ),
              ],
            ),
            Bottom_navigator_bar(),
          ],
        ),
      ),
    );
  }
}

List<Widget> screans = [
  Home_screan(),
  LoginScrean(),
  Home_screan(),
  Home_screan(),
  Home_screan(),
];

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
