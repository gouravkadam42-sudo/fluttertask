import 'package:flutter/material.dart';
import '../../data/services/nse_future_service.dart';
import '../../data/models/nse_future_model.dart';
import '../widgets/nse_future_tile.dart';

class NseFutureScreen extends StatefulWidget {
  const NseFutureScreen({super.key});
  @override
  State<NseFutureScreen> createState() => _NseFutureScreenState();
}

class _NseFutureScreenState extends State<NseFutureScreen> {
  final service = NseFutureService();
  late Future<List<NseFuture>> _futureList;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _futureList = service.fetchNseFutures();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NseFuture>>(
      future: _futureList,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        var list = snapshot.data ?? [];
        if (_search.isNotEmpty) {
          list = list.where((e) => e.name.toLowerCase().contains(_search.toLowerCase())).toList();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            children: [
              // Search field
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey.shade400),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration.collapsed(hintText: 'Search Nse Futures', hintStyle: TextStyle(
                          color: Color(0xFFDFE2E4),
                        )),
                        onChanged: (v) => setState(() => _search = v),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      _futureList = service.fetchNseFutures();
                    });
                    await _futureList;
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      return NseFutureTile(item: list[i]);
                    },
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
