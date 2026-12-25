import 'package:flutter/material.dart';
import './view/home_view.dart';
import './models/songthaew_model.dart';

List<SongthaewModel> songthaewList = [
  SongthaewModel(
    plateNumber: '12-1234',
    routeNumber: '13',
    startTerminal: 'ရန်ကုန်မြို့နယ်',
    endTerminal: 'မင်္ဂလာဒုံ',
    color: 'ဝါ',
  ),
  SongthaewModel(
    plateNumber: '12-5678',
    routeNumber: '48',
    startTerminal: 'လှိုင်',
    endTerminal: 'ပေါက်',
    color: 'ပန်းရောင်',
  ),
];
void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomeView()));
}
