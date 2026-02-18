import 'dart:math';

import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/change_password.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/forget_pass.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/login_screen.dart';
import 'package:final_project_tamkeen/feature/category/presentaion_layer/categoryy.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/becom_provider.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/reset_password.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/register.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_code.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_forgetpass.dart';
import 'package:final_project_tamkeen/feature/contact_us/presentation_layer/screen/contact_us.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/edit_profile.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/home1page.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/navigator_bottom.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/offerlist.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/provider_details.dart';
import 'package:final_project_tamkeen/feature/government/presentaion/government.dart';
import 'package:final_project_tamkeen/feature/pages/presentation/privacy_policy.dart';
import 'package:final_project_tamkeen/feature/splash.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        login: (context) => LoginScreen(),
        splash: (context) => const Splash(),
        register: (context) => Registerr(),
        // verify: (context) =>  VerifyCode(phone: wisget.phone,),
        homepage1: (context) => const Home1page(),
        becomeaprovider:(context)=>BecomProvider(),
        forgetPassword: (context) => ForgetPassword(),
        // resetpassword: (context) => const ResetPassword(),
        offerList: (context) => Offerlist(),
        navigator_bar:(context)=>NavigatorBottom(),
        editProfile:(context)=>EditProfile(),
        contact_us:(context)=>ContactUs(),
        government_enitities:(context)=>Government(),
        privacy_policy:(context)=>PrivacyPolicy(),
        chang_password:(context)=> ChangePassword(),
        providerDetails:(context)=>ProviderDetails(),
      notifcations:(context)=>NotificationScreen(),
        category:(context)=>Categoryy(),
      },
      // initialRoute:  register,
      initialRoute: splash,
      // home: ResetPassword(phone: '0944369035', code: '1111'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
