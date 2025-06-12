import 'package:news_app_flutter/common/all_imports.dart';
import 'package:news_app_flutter/pages/login_page.dart';
import 'package:news_app_flutter/pages/profile_page.dart';
import 'package:news_app_flutter/pages/sign_up_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String pageName = '/homepage';
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    var profile = Provider.of<Profile>(context);
    List<Widget> pages = [
      SecondPage(),
      Container(),
      Container(),
      profile.user != null
          ? ProfilePage(userData: profile.userData)
          : profile.isLoginPage
          ? LoginPage()
          : SignUpPage(),
    ];
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(index: _currentIndex, children: pages),
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            /// Home
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Home"),
              selectedColor: Color(0xff76FF92),
            ),
      
            /// Likes
            SalomonBottomBarItem(
              icon: Icon(Icons.favorite_border),
              title: Text("Likes"),
              selectedColor: Color(0xff76FF92),
            ),
      
            /// Search
            SalomonBottomBarItem(
              icon: Icon(Icons.notifications),
              title: Text("Notification"),
              selectedColor: Color(0xff76FF92),
            ),
      
            /// Profile
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Color(0xff76FF92),
            ),
          ],
        ),
      ),
    );
  }
}
