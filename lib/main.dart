import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_store/auth/login.dart';
import 'package:tech_store/orders/done.dart';
import 'package:tech_store/app/mainscreen.dart';
import 'package:tech_store/auth/signup.dart';
import 'package:tech_store/storage/data.dart';
import 'package:tech_store/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();
  var pref = await SharedPreferences.getInstance();
  var pref2 = pref.getBool("isdark") ?? true;
  runApp(MyApp(isdark: pref2));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isdark});
  final bool isdark;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Themeapp(isdark)),
        ChangeNotifierProvider(create: (context) => NavProvider()),
        ChangeNotifierProvider(create: (context) => Cartitems()),
        ChangeNotifierProvider(create: (context) => Favitems()),
      ],
      child: Consumer<Themeapp>(
        builder: (context, theme, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            //////////////////////////////
            theme: ThemeData(
              brightness: Brightness.light,
              scaffoldBackgroundColor: Colors.white,
              textTheme: const TextTheme(
                bodyMedium: TextStyle(color: Colors.black),
              ),
              cardTheme: CardThemeData(color: Colors.grey[100]),
              appBarTheme: AppBarTheme(
                elevation: 0,
                titleTextStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.black,
                ),
                foregroundColor: Colors.black,
                backgroundColor: Colors.white,
                iconTheme: IconThemeData(color: Colors.black),
              ),
              bottomNavigationBarTheme: BottomNavigationBarThemeData(
                backgroundColor: Colors.white,
                selectedItemColor: Colors.red,
                unselectedItemColor: Colors.black,
              ),
            ),
            //////////////////////////////
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              textTheme: const TextTheme(
                bodyMedium: TextStyle(color: Colors.white),
              ),
              cardTheme: CardThemeData(color: Colors.grey[900]),
              colorScheme: const ColorScheme.dark(
                primary: Colors.red,
                onSurface: Colors.white,
              ),
              appBarTheme: AppBarTheme(
                elevation: 0,
                titleTextStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.white,
                ),
                foregroundColor: Colors.white,
                iconTheme: IconThemeData(color: Colors.white),
              ),
              bottomNavigationBarTheme: BottomNavigationBarThemeData(
                selectedItemColor: Colors.red,
                unselectedItemColor: Colors.white,
              ),
            ),
            //////////////////////////////
            themeMode: theme.theme,
            //////////////////////////////
            home: StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Login();
                }
                if (snapshot.data == null) {
                  return const Login();
                }
                return const Mainscreen();
              },
            ),
            routes: {
              "login": (context) => const Login(),
              "signup": (context) => const Signup(),
              "home": (context) => const Mainscreen(),
              "done": (context) => const Done(),
            },
          );
        },
      ),
    );
  }
}
