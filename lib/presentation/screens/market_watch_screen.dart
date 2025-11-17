import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'indian_market_screen.dart';

class MarketWatchScreen extends StatefulWidget {
  const MarketWatchScreen({super.key});

  @override
  State<MarketWatchScreen> createState() => _MarketWatchScreenState();
}

class _MarketWatchScreenState extends State<MarketWatchScreen> {
  int bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,

        //================ APP BAR ================
        appBar: AppBar(
            //toolbarHeight: 50,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.appBarGradient,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: const Text(
              'Market Watch',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 19,
              ),
            ),
            centerTitle: false,
            leading: const Padding(
              padding: EdgeInsets.only(left: 8.0),
              child: Icon(Icons.menu, color: Colors.black),
            ),
            actions: [
              // Wallet box
              Padding(
                padding: const EdgeInsets.only(right: 10),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Wallet Clicked"),
                          duration: Duration(seconds: 1),
                          behavior: SnackBarBehavior.floating,
                          margin: EdgeInsets.only(bottom: 0),
                          padding: EdgeInsets.all(16),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Image.asset('assets/ic_wallet.png', height: 20, width: 20),
                          const SizedBox(width: 6),
                          Text(
                            '122200',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              foreground: Paint()
                                ..shader = const LinearGradient(
                                  colors: [
                                    Color(0xff5b8cff),
                                    Color(0xffc06bff),
                                  ],
                                ).createShader(const Rect.fromLTWH(0, 0, 80, 20)),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
              ),

              // Notification Icon
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Notifications Clicked"),
                        duration: Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                        margin: EdgeInsets.only(bottom: 0),
                        padding: EdgeInsets.all(16),
                      ),
                    );
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset('assets/ic_notification.png', height: 26, width: 26),
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '10',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],

            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(55),
              child: TabBar(
                //isScrollable: false,
                //labelPadding: EdgeInsets.zero,
                indicatorColor: Colors.black,
                //indicatorPadding: const EdgeInsets.only(top: 10),

                isScrollable: true,
                //padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.symmetric(horizontal: 8),
                tabAlignment: TabAlignment.start,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                //indicatorColor: Colors.white,
                tabs: [
                  Tab(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/ic_indian.png',
                          height: 25,
                          width: 25,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Indian Market',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Tab(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/ic_international.png',
                          height: 25,
                          width: 25,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'International',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Tab(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/ic_forex.png',
                          height: 25,
                          width: 25,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Forex Futures',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Tab(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/ic_bitcoin.png',
                          height: 25,
                          width: 25,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Crypto Futures',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),


        //============== BODY ===============
        body: const TabBarView(
          children: [
            IndianMarketScreen(),
            Center(child: Text("International Coming Soon", style: TextStyle(color: Colors.black))),
            Center(child: Text("Forex Coming Soon", style: TextStyle(color: Colors.black))),
            Center(child: Text("Crypto Coming Soon", style: TextStyle(color: Colors.black))),
          ],
        ),

        //============== FLOATING BUTTON ===============
        floatingActionButton: Container(
          height: 55,
          width: 55,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xff5b8cff), Color(0xffc06bff)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,


        //============== BOTTOM CURVED BAR ===============
        bottomNavigationBar: _customBottomBar(),
      ),
    );
  }

  // ----------------- Custom Bottom Bar -----------------
  Widget _customBottomBar() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        gradient: AppColors.bottomNavGradientTransparent,
        image: DecorationImage(
          image: AssetImage("assets/ic_bottombar.png"),
          fit: BoxFit.fill,
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomItem("assets/ic_favourite.png", 0, "Favorites"),
          _bottomItem("assets/ic_order.png", 1, "Order"),
          _bottomItem("assets/ic_fab.png", 2, "Watchlist"),
          _bottomItem("assets/ic_position.png", 3, "Positions"),
          _bottomItem("assets/ic_wallet2.png", 4, "Wallet"),
        ],
      ),
    );
  }

  Widget _bottomItem(String icon, int index, String label) {
    final bool isActive = bottomIndex == index;
    return InkWell(
      onTap: () {
        setState(() => bottomIndex = index);

        if (index == 2) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MarketWatchScreen()),);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(label+" "),
              duration: const Duration(seconds: 1),
              behavior: SnackBarBehavior.floating,
              margin: EdgeInsets.only(bottom: 0),
              padding: EdgeInsets.all(16),
            ),
          );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),

          index == 2
              ?
          ImageIcon(AssetImage(icon), color: Colors.transparent, size: 20,)
              :
          ImageIcon(AssetImage(icon), color: isActive ? Colors.white : Colors.white70, size: 20,),

          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive ? Colors.white : Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
