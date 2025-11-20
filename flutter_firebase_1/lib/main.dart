// lib/main.dart

// ...

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_1/firebase_options.dart';
import 'package:flutter_firebase_1/restaurant_list.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Error init Firebase: $e");
  }

  // *** ປ່ຽນ return const MainApp(); ເປັນ runApp(const MainApp()); ***
  runApp(const MainApp());
}

// ... ຖ້າທ່ານມີ MainApp Widget ທີ່ຕ້ອງສົ່ງຄືນ ...
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: RestaurantList(), // ໃຫ້ແນ່ໃຈວ່າໄດ້ Import RestaurantList ແລ້ວ
    );
  }
}
