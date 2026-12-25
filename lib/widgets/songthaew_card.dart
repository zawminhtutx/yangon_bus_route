import 'package:flutter/material.dart';
import '../models/songthaew_model.dart';

class SongthaewCard extends StatelessWidget {
  final SongthaewModel songthaew;

  const SongthaewCard({super.key, required this.songthaew});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'လမ်းကြောင်း ${songthaew.routeNumber} ကို နှိပ်သည်',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    songthaew.routeNumber,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: songthaew.color == 'ဝါ'
                          ? Colors.amber[800]
                          : Colors.blue[900],
                    ),
                  ),
                  Chip(
                    label: Text('ယဉ်နံ - ${songthaew.plateNumber}'),
                    backgroundColor: Colors.grey[200],
                  ),
                ],
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.flight_takeoff, size: 16, color: Colors.green),
                  SizedBox(width: 4),
                  Text(songthaew.startTerminal),
                  Icon(Icons.arrow_forward, size: 16),
                  Icon(Icons.flight_land, size: 16, color: Colors.red),
                  Expanded(child: Text(songthaew.endTerminal)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
