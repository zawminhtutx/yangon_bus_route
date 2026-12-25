import 'package:flutter/material.dart';
import './route_search_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ရန်ကုန် Songthaew')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('မင်္ဂလာပါ!'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RouteSearchView()),
              ),
              child: Text('Songthaew များကို ကြည့်ရန်'),
            ),
          ],
        ),
      ),
    );
  }
}
