import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_12/firebase_options.dart';
import 'package:flutter_application_12/screens/Cart%20empty%20Shown%20from%20wishlist%20screen/Cart_empty_Shown_from_wishlist_screen.dart';
import 'package:flutter_application_12/screens/add%20vouncher%20screen/add_vouncher_screen.dart';
import 'package:flutter_application_12/screens/cart%20screen/cart_screen.dart';
import 'package:flutter_application_12/screens/create%20account%20screen/create_account%20screen.dart';
import 'package:flutter_application_12/screens/dashboard%20screen/dashboard_screen.dart';
import 'package:flutter_application_12/screens/flash%20sale%20screen/flash_sale_screen.dart';
import 'package:flutter_application_12/screens/flash%20sale+live%20screen/flash_sale_+live_screen.dart';
import 'package:flutter_application_12/screens/hello%20card%20screen/hello_card_screen.dart';
import 'package:flutter_application_12/screens/login%20screen/login_screen.dart';
import 'package:flutter_application_12/screens/maximum%20attempts%20screen/maximum_attempts_screen.dart';
import 'package:flutter_application_12/screens/new%20password%20screen/new_password_screen.dart';
import 'package:flutter_application_12/screens/password%20recovery%20code/password_recovery_code.dart';
import 'package:flutter_application_12/screens/password%20recovery%20screen/password_recovery_screen.dart';
import 'package:flutter_application_12/screens/password%20screen/password_screen.dart';
import 'package:flutter_application_12/screens/password%20typing%20screen/passwprd_typing_screen.dart';
import 'package:flutter_application_12/screens/profile%20screen/profile_screen.dart';
import 'package:flutter_application_12/screens/ready%20card%20screen/ready_card_screen.dart';
import 'package:flutter_application_12/screens/shop%20screen/shop_screen.dart';
import 'package:flutter_application_12/screens/vouncher%20added%20screen/vouncher_screen.dart';
import 'package:flutter_application_12/screens/welcome%20screen/welcome%20_screen.dart';
import 'package:flutter_application_12/screens/whish%20list%20screen/whish_list_screen.dart';
import 'package:flutter_application_12/screens/wrong%20password%20screen/wrong_password_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}
         
class MyApp extends StatelessWidget {
  const MyApp({super.key});

    @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'marketplace aap',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const WishlistScreen(),
    );
  }
}


//saira aziz a god girl 
