import 'package:flutter/material.dart';
import 'package:providerapp/presentation/screens/ncx_future_screen.dart';
import 'package:providerapp/presentation/screens/ncx_option_screen.dart';
import 'package:providerapp/presentation/screens/nse_option_screen.dart';
import 'nse_future_screen.dart';

class IndianMarketScreen extends StatefulWidget {
  const IndianMarketScreen({super.key});

  @override
  State<IndianMarketScreen> createState() => IndianMarketState();
}

class IndianMarketState extends State<IndianMarketScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: TabBar(
              dividerColor: Colors.transparent,
              controller: _tabController,
              indicator: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF436EDD),
                    Color(0xFFAF7CE3),
                    Color(0xFFAF69C7),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              labelColor: Colors.white,
              labelPadding: EdgeInsets.all(2),
              unselectedLabelColor: Colors.grey[700],

              tabs: const [
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), 
                    child: Text(
                      "NSE FUTURES",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), 
                    child: Text(
                      "NSE OPTION",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), 
                    child: Text(
                      "MCX FUTURES",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), 
                    child: Text(
                      "MCX OPTION",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                NseFutureScreen(),
                NseOptionScreen(),
                NcxFutureScreen(),
                NcxOptionScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
