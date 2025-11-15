import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:walletapp/utils/button.dart';
import 'package:walletapp/utils/card.dart';
import 'package:walletapp/utils/list_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // page controller
  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: Text("My Cards"),
        actions: [
          Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.add),
              ),

        ],
      ),
      backgroundColor: Colors.grey[300],
      body: Column(
        children: [
          // appbar
          
          SizedBox(height: 25),
          // cards
          Container(
            height: 200,
            child: PageView(
              scrollDirection: Axis.horizontal,
              controller: _controller,
              children: [
                MyCard(
                  balance: 5000,
                  cardNumber: 12345678,
                  expiryMonth: 12,
                  expiryYear: 27,
                  color: Colors.green[500],
                ),
                MyCard(
                  balance: 53289323,
                  cardNumber: 87654321,
                  expiryMonth: 1,
                  expiryYear: 30,
                  color: Colors.deepOrange[800],
                ),
                MyCard(
                  balance: 5323,
                  cardNumber: 876453421,
                  expiryMonth: 6,
                  expiryYear: 28,
                  color: Colors.amber[700],
                ),
              ],
            ),
          ),
          SizedBox(height: 25),
          SmoothPageIndicator(
            controller: _controller,
            count: 3,
            effect: ExpandingDotsEffect(activeDotColor: Colors.amber.shade400),
          ),
          SizedBox(height: 25),
          // 3 buttons -> send pay + bills
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // send button
                MyButton(icon: Icons.send_rounded, buttonText: 'Send'),
                // pay button
                MyButton(icon: Icons.paypal, buttonText: 'Pay'),
                // bill button
                MyButton(icon: Icons.money, buttonText: 'Bills'),
              ],
            ),
          ),
          SizedBox(height: 25),






          // column -> statss + transaction
          MyListTile(icon: Icons.stacked_bar_chart, tileTitle: "Statistics", tileSubtitle: "Payment and Income"),
          
        ],
      ),
    );
  }
}
