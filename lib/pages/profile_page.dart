import 'package:firebase_storage/firebase_storage.dart';
import 'package:news_app_flutter/common/all_imports.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';

class ProfilePage extends StatefulWidget {
  final Map<String, dynamic>? userData;
  const ProfilePage({super.key, this.userData});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();
  File? _image;

  Future<void> pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        Navigator.pop(context);
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
    );
    if (pickedFile != null) {
      setState(() {
        Navigator.pop(context);
        _image = File(pickedFile.path);
      });
    }
  }

  void onPressedChangePicture() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Select picture from',
            style: TextStyle(
              fontFamily: 'Outfit',
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            ListTile(
              title: Text(
                'Camera',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Icon(Icons.camera_alt),
              onTap: pickImageFromCamera,
            ),
            ListTile(
              title: Text(
                'Gallery',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Icon(Icons.photo_library),
              onTap: pickImageFromGallery,
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var profile = Provider.of<Profile>(context);
    var size = MediaQuery.sizeOf(context);
    var Size(:width, :height) = size;
    height -= 70;

    return SafeArea(
      child: Scaffold(
        appBar: appBar(
          width: width,
          appBarTitle: 'Profile Overview',
          leftIcon: Icon(Icons.arrow_back),
          rightIcon: Icon(Icons.bookmark),
          onPressedLeftIcon: () => GoRouter.of(context).pop(),
          onPressedRightIcon: () {},
        ),
        backgroundColor: Colors.white,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: height * 0.6,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CircleAvatar(
                        radius: 65,
                        backgroundColor: Color(0xff76FF92),
                        backgroundImage:
                            _image == null
                                ? AssetImage('assets/images/user_img.jpg')
                                : FileImage(_image!),
                      ),
                      GestureDetector(
                        onTap: onPressedChangePicture,
                        child: Text(
                          'Change picture',
                          style: TextStyle(
                            fontSize: 17,
                            color: Color(0xff76FF92),
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 24),
                      Text(
                        'Name: ${widget.userData?['name'] ?? 'Saim'}',
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Email: ${widget.userData?['email'] ?? 'saim@gmail.com'}',
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Material(
                        color: Color(0xff76FF92),
                        child: InkWell(
                          onTap: () async {
                            await FirebaseAuth.instance.signOut();
                            profile.onPressedLogin();
                          },
                          child: SizedBox(
                            width: width * 0.5,
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Text(
                                  'Sign out',
                                  style: TextStyle(
                                    fontFamily: 'Outfit',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ListTile(
                        title: Text(
                          'Messages',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        leading: Icon(Icons.message),
                      ),
                      ListTile(
                        title: Text(
                          'Favourites',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        leading: Icon(Icons.favorite),
                      ),
                      ListTile(
                        title: Text(
                          'Settings',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        leading: Icon(Icons.settings),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
