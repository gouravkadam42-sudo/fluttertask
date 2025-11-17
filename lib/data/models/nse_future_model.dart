class NseFuture {
  final String name;
  final String expiry;
  final double changePercent;
  final double sell;
  final double buy;

  NseFuture({
    required this.name,
    required this.expiry,
    required this.changePercent,
    required this.sell,
    required this.buy,
  });

  factory NseFuture.fromJson(Map<String, dynamic> json) {
    return NseFuture(
      name: json['name'] as String,
      expiry: json['expiry'] as String,
      changePercent: (json['changePercent'] as num).toDouble(),
      sell: (json['sell'] as num).toDouble(),
      buy: (json['buy'] as num).toDouble(),
    );
  }
}
