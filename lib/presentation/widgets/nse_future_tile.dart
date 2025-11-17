import 'package:flutter/material.dart';
import '../../data/models/nse_future_model.dart';

final Map<String, String> bankIcons = {
  "AXIS": "assets/ic_axis.png",
  "HDFC": "assets/ic_hdfc.png",
  "RELIANCE": "assets/ic_axis.png",
  "INFY": "assets/ic_axis.png",
  "TCS": "assets/ic_axis.png",
  "ICICI": "assets/ic_icici.png",
  "SBI": "assets/ic_axis.png",
  "KOTAK": "assets/ic_axis.png",
  "BAJAJ": "assets/ic_axis.png",
};

String extractBankName(String name) {
  return name.split(" ").first.toUpperCase();
}

Widget dynamicBankIcon(String bankName) {
  final iconPath = bankIcons[bankName];

  if (iconPath != null) {
    return Image.asset(iconPath, width: 23, height: 23, fit: BoxFit.contain);
  }

  return const Icon(Icons.account_balance, color: Colors.purple, size: 23);
}

class NseFutureTile extends StatelessWidget {
  final NseFuture item;
  const NseFutureTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isNegative = item.changePercent < 0;

    return Container(
      padding: const EdgeInsets.all(6),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT — Dynamic Bank Icon
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 50),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 12),
                    Container(
                      child: dynamicBankIcon(
                        extractBankName(item.name),
                      ),
                    ),
                    SizedBox(height: 20),
                    Icon(
                      isNegative ? Icons.trending_down : Icons.trending_up,
                      color: isNegative ? Color(0xFFFF0000) : Color(0xFF256EFD),
                      size: 18,
                    )
                    ,
                  ],
                ),
              ),
              const SizedBox(width: 10),

              /// MIDDLE TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                    ,
                    const SizedBox(height: 2),

                    Text(item.expiry, style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Text(
                          '${item.changePercent.toStringAsFixed(2)}%',
                          style: TextStyle(
                            color: isNegative ? Color(0xFFFF0000) : Color(0xFF256EFD),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 6),

                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x11000000),
                                blurRadius: 4,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/ic_chart.png',
                                width: 13,
                                height: 13,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                'Chart',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFAC876C),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              /// RIGHT Buy/Sell Boxes
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 170),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _priceBox('Sell', item.sell, Colors.red,context),
                    const SizedBox(width: 8),
                    _priceBox('Buy', item.buy, Colors.blue,context),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          const Divider(height: 16, thickness: 0.5, color: Colors.black12),
        ],
      ),
    );
  }

  Widget _priceBox(String title, double price, Color color, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Color(0x11000000), blurRadius: 6)
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              print("Price clicked: "+title+" "+price.toString());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(title+" "+price.toString()),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.only(bottom: 0),
                  padding: EdgeInsets.all(16),
                ),
              );
            },
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6768E1),
              ),
            ),
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () {
              print("Price clicked: "+title+" "+price.toString());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(title+" "+price.toString()),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.only(bottom: 0),
                  padding: EdgeInsets.all(16),
                ),
              );
            },
            child: Text(
              price.toStringAsFixed(2),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
