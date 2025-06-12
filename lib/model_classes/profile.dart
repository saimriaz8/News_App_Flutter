import 'package:news_app_flutter/common/all_imports.dart';

class Profile extends ChangeNotifier {
  bool isLoginPage = true;
  bool isLoginSuccessful = false;
  Map<String, dynamic>? userData;
  User? user = FirebaseAuth.instance.currentUser;
  bool obscureText = true;

  void loginSuccessful({User? user, required Map<String, dynamic> userData}) {
    this.user = user;
    isLoginSuccessful = true;
    this.userData = userData;
    notifyListeners();
  }

  void onPressedLogin() {
    isLoginPage = true;
    isLoginSuccessful = false;
    user = FirebaseAuth.instance.currentUser;
    notifyListeners();
  }

  void onPressedSignUp() {
    isLoginPage = false;
    user = FirebaseAuth.instance.currentUser;
    notifyListeners();
  }

  void onPressedShowPassword() {
    obscureText = !obscureText;
    notifyListeners();
  }
}
