import 'package:flutter/material.dart';
import 'package:flutterui/wedgets/custom_item.dart';

class Home_page extends StatefulWidget {
  Home_page({super.key});

  @override
  State<Home_page> createState() => _Home_pageState();
}

class _Home_pageState extends State<Home_page> {
  final List<String> catagories = [
    'All',
    'SmartPhone',
    'HeadPhone',
    'Laptops',
    'Consoles',
  ];

  int isselect = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Dicover', style: TextStyle(fontSize: 28)),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.shopping_bag_outlined, size: 30),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey[300],
                    hintText: 'sreach',
                    suffixIcon: Icon(Icons.search, size: 35),
                  ),
                ),
                SizedBox(height: 20),
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Color(0xff1cc463),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Text(
                                'Clearance\nSales',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 28,
                                ),
                              ),
                              SizedBox(height: 12),
                              Container(
                                width: 160,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    '% Up To 50%',
                                    style: TextStyle(
                                      color: Color(0xff1cc463),
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -2,
                      left: 0,
                      right: -180,
                      bottom: -60,
                      child: Image.asset('assets/images/ph.png'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Categories', style: TextStyle(fontSize: 24)),
                    Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1ac463),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  height: 50,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final bool isselectl = isselect == index;
                      return IntrinsicWidth(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isselect = index;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                width: 2,
                                color: isselectl
                                    ? Color(0xff1ac463)
                                    : Colors.black,
                              ),
                              color: isselectl
                                  ? Color(0xff1ac463)
                                  : Colors.white,
                            ),
                            child: Center(
                              child: Text(
                                catagories[index],
                                style: TextStyle(
                                  fontSize: 20,
                                  color: isselectl
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 8),
                    itemCount: catagories.length,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 600,
                  child: GridView(
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      crossAxisSpacing: 25,
                    ),
                    children: [
                      CustomItem(
                        image: 'assets/images/lr.png',
                        name: 'Iphone 14',
                        rate: '5.8',
                        price: '800.00',
                      ),
                      CustomItem(
                        image: 'assets/images/st.png',
                        name: 'Stand',
                        rate: '6.0',
                        price: '27.00',
                      ),
                      CustomItem(
                        image: 'assets/images/air.png',
                        name: 'Airpods',
                        rate: '4.9',
                        price: '132.00',
                      ),
                      CustomItem(
                        image: 'assets/images/ph.png',
                        name: 'Iphone X',
                        rate: '8.8',
                        price: '600.00',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
