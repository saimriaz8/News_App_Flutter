import 'package:news_app_flutter/common/all_imports.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  static const String pageName = '/loginpage';

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formStateKey = GlobalKey();
  late AnimationController _animationControllerName;
  late Animation<double> _animationName;
  late AnimationController _animationControllerEmail;
  late Animation<double> _animationEmail;
  late AnimationController _animationControllerPassword;
  late Animation<double> _animationPhone;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _nameController;

  Color textFieldNameColor = Colors.black;
  Color textFieldEmailColor = Colors.black;
  Color textFieldPasswordColor = Colors.black;
  String email = 'Email';
  String password = 'Password';
  String name = 'Name';
  List<Color> listOfColor = [
    const Color(0xFF000000), // Black (Main Heading Text)
    const Color(0xFF1A1A1A), // Almost Black (Subheadings & Strong Text)
    const Color(0xFF333333), // Dark Gray (Input Labels & Form Titles)
    const Color(0xFF4A4A4A), // Slightly Lighter Dark Gray (Balance for Text)
    const Color(0xFF555555), // Medium Gray (Placeholder Text)
    const Color(
      0xFF666666,
    ), // Slightly Lighter Medium Gray (Supportive Elements)
    const Color(0xFF777777), // Light Gray (Disabled Text & Muted Labels)
    const Color(0xFF8C8C8C), // Muted Gray (Secondary Text)
    const Color(0xFFA0A0A0), // Soft Neutral Gray (For Less Important Text)
    const Color(0xFFB0B0B0), // Light Neutral Gray (Subtle Separators)
    const Color(0xFFCCCCCC), // Soft Gray (Input Borders & Dividers)
    const Color(0xFFD9D9D9), // Very Light Gray (Background & Panels)
    const Color(0xFFE0E0E0), // Lighter Gray (Input Background)
    const Color(0xFFEAEAEA), // Extra Light Gray (Card & Form Background)
    const Color(0xFFF5F5F5), // Near White (Overall Background)
  ];

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _nameController = TextEditingController();
    _animationControllerName = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..addListener(() {
      setState(() {});
    });
    _animationControllerEmail = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..addListener(() {
      setState(() {});
    });

    _animationControllerPassword = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..addListener(() {
      setState(() {});
    });

    _animationName = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: 15), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 15, end: -15), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -15, end: 10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10, end: -10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -10, end: 5), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 5, end: 0), weight: 2),
    ]).animate(_animationControllerName);

    _animationEmail = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: 10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10, end: -10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -10, end: 8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8, end: -8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8, end: 5), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 5, end: 0), weight: 2),
    ]).animate(_animationControllerEmail);

    _animationPhone = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: 10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10, end: -10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -10, end: 8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8, end: -8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8, end: 5), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 5, end: 0), weight: 2),
    ]).animate(_animationControllerPassword);
  }

  @override
  void dispose() {
    super.dispose();
    _animationControllerName.dispose();
    _animationControllerEmail.dispose();
    _animationControllerPassword.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
  }

  // String? isTextFieldEmpty(String? value) {
  //   setState(() {});
  //   if (value != '') {
  //     textFieldNameColor = Colors.black;
  //     name = 'Name';
  //     return null;
  //   } else {
  //     textFieldNameColor = Colors.red;
  //     name = 'Field is empty';
  //     _animationControllerName.forward(from: 0);
  //     return '';
  //   }
  // }

  String? correctEmail(String? value) {
    setState(() {});
    if (value.isValidEmail()) {
      textFieldEmailColor = Colors.black;
      return null;
    } else {
      email = 'Invalid email';
      textFieldEmailColor = Colors.red;
      _animationControllerEmail.forward(from: 0);
      return '';
    }
  }

  String? correctPassword(String? value) {
    setState(() {});
    if (value.isvalidPassword()) {
      textFieldPasswordColor = Colors.black;
      return null;
    } else {
      password = 'Password must contain upper and lower case letter';
      textFieldPasswordColor = Colors.red;
      _animationControllerPassword.forward(from: 0);
      return '';
    }
  }

  String? correctName(String? value) {
    if (value != '') {
      textFieldNameColor = Colors.black;
      return null;
    } else {
      name = 'Name field not be null';
      textFieldNameColor = Colors.red;
      _animationControllerName.forward(from: 0);
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    final Size(:width, :height) = size;
    var profile = Provider.of<Profile>(context);

    Future<void> signUp(String name, String email, String password) async {
  try {
    // Create user in Firebase Auth
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    // Get user ID
    String uid = userCredential.user!.uid;

    // Save user data in Firestore
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'createdAt': Timestamp.now(),
    });

    // Read back the user data (optional)
    final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (!doc.exists || doc.data() == null) {
      throw Exception("User data not found in Firestore.");
    }

    final userData = doc.data()!;

    
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User registered successfully!'),
        ),
      );
    profile.loginSuccessful(user: userCredential.user, userData: userData);

  } on FirebaseAuthException catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.message}'),
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unexpected error: $e'),
        ),
      );
    }
  }
}


    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xffFFFFFF),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              SizedBox(
                width: width,
                child: Center(
                  child: AnimatedTextKit(
                    repeatForever: true,
                    animatedTexts: [
                      ColorizeAnimatedText(
                        'Sign up here',
                        textStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Outfit',
                        ),
                        colors: listOfColor,
                        speed: const Duration(milliseconds: 800),
                      ),
                    ],
                  ),
                ),
              ),
              Material(
                elevation: 20,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: width * 0.9,
                  height: height * 0.5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Center(
                    child: Form(
                      key: _formStateKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Transform.translate(
                            offset: Offset(_animationName.value, 0),
                            child: SizedBox(
                              width: width * 0.8,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: textFieldNameColor,
                                    ),
                                  ),
                                  TextFormField(
                                    controller: _nameController,
                                    cursorColor: Colors.black,
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xffEFF0F0),
                                      border: InputBorder.none,
                                    ),
                                    validator: correctName,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(_animationEmail.value, 0),
                            child: SizedBox(
                              width: width * 0.8,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    email,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: textFieldEmailColor,
                                    ),
                                  ),
                                  TextFormField(
                                    controller: _emailController,
                                    cursorColor: Colors.black,
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xffEFF0F0),
                                      border: InputBorder.none,
                                    ),
                                    validator: correctEmail,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(_animationPhone.value, 0),
                            child: SizedBox(
                              width: width * 0.8,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    password,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: textFieldPasswordColor,
                                    ),
                                  ),
                                  TextFormField(
                                    controller: _passwordController,
                                    cursorColor: Colors.black,
                                    obscureText: profile.obscureText,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color(0xffEFF0F0),
                                      border: InputBorder.none,
                                      suffixIcon: IconButton(
                                        onPressed:
                                            profile.onPressedShowPassword,
                                        icon:
                                            profile.obscureText
                                                ? Icon(Icons.visibility_off)
                                                : Icon(Icons.visibility),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: width * 0.8,
                            height: 45,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formStateKey.currentState?.validate() ??
                                    false) {
                                  String email = _emailController.text.trim();
                                  String password =
                                      _passwordController.text.trim();
                                  String name = _nameController.text.trim();
                                  signUp(name, email, password);
                                }
                              },
                              style: ButtonStyle(
                                foregroundColor: const WidgetStatePropertyAll(
                                  Colors.white,
                                ),
                                backgroundColor: const WidgetStatePropertyAll(
                                  Color(0xff76FF92),
                                ),
                                shape: WidgetStatePropertyAll(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              child: const Text(
                                'Sign up',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              children: [
                                Text(
                                  'Or',
                                  style: TextStyle(
                                    fontFamily: 'Outfit',
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: profile.onPressedLogin,
                                  child: Text(
                                    'Already have an account',
                                    style: TextStyle(
                                      fontFamily: 'Outfit',
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
