import 'package:flutter/material.dart';

class RouteSearchView extends StatefulWidget {
  const RouteSearchView({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _RouteSearchViewState createState() => _RouteSearchViewState();
}

class _RouteSearchViewState extends State<RouteSearchView> {
  String _startLocation = '';
  String _endLocation = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('လမ်းကြောင်း ရှာဖွေခြင်း')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'စဆင်မည့် နေရာ'),
              onChanged: (value) => _startLocation = value,
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(labelText: 'ရောက်မည့် နေရာ'),
              onChanged: (value) => _endLocation = value,
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _performSearch,
              icon: Icon(Icons.search),
              label: Text('ရှာဖွေမည်'),
            ),
            SizedBox(height: 20),
            Text('ရလဒ် - $_startLocation -> $_endLocation'),
          ],
        ),
      ),
    );
  }

  void _performSearch() {
    if (_startLocation.isEmpty || _endLocation.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('နေရာနှစ်ခုလုံး ရွေးချယ်ပေးပါ')));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('စဆင်: $_startLocation | ရောက်: $_endLocation')),
    );
  }
}
