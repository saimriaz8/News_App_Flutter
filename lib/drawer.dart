import 'package:news_app_flutter/common/all_imports.dart';

class AppDrawer extends StatelessWidget {
  final double width;
  final double height;
  const AppDrawer({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 160,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/drawer_img.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(padding: EdgeInsets.only(left: 5), child: Text('Account Settings', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, fontFamily: 'Outfit'),softWrap: true,)),
          SizedBox(
            height: height * 0.7,
            child: Column(
              children: [
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('My Bookmark'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('Languages'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('Notifications'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('Help'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('About us'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    child: ListTile(
                      title: const Text('Privacy policy'),
                      titleTextStyle: TextStyle(
                        fontFamily: 'Outfit',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      subtitleTextStyle: TextStyle(),
                      trailing: const Icon(Icons.chevron_right, size: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: SizedBox(
              width: width,
              child: Center(
                child: Text(
                  'All right reserved',
                  style: TextStyle(fontFamily: 'Outfit', fontSize: 17),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
