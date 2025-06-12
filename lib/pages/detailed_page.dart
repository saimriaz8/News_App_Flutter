import '../common/all_imports.dart';
import 'package:intl/intl.dart';
class DetailedPage extends StatefulWidget {
  final Article article;
  const DetailedPage({super.key, required this.article});

  static const String pageName = '/detailpage';
  @override
  State<DetailedPage> createState() => _DetailedPageState();
}

class _DetailedPageState extends State<DetailedPage> {
  String _cleanContent(String content) {
    return content.replaceAll(RegExp(r'\[\+\d+\s+chars\]'), '').trim();
  }

  Future<void> _urlLauncher() async {
    var rawUrl = widget.article.url;
    final fallbackUrl = Uri.parse('https://www.google.com/404');

    // Ensure the URL starts with http/https
    final Uri url =
        Uri.tryParse(rawUrl ?? '')?.hasAbsolutePath == true &&
                (rawUrl?.startsWith('http') ?? false)
            ? Uri.parse(rawUrl!)
            : fallbackUrl;

    final bool launched = await launchUrl(
      url,
      mode: LaunchMode.externalApplication, // Use this for Android
    );

    if (!launched) {
      print('Could not launch $url');
    }
  }

  void onPressedBackArrow() {
    GoRouter.of(context).pop();
  }

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    String isoDate = widget.article.publishedAt ?? "2025-05-16T14:37:00Z";
    DateTime parsedDate = DateTime.parse(isoDate);
    String formattedDate = DateFormat(
      'MMMM dd, yyyy – h:mm a',
    ).format(parsedDate.toLocal());

    var size = MediaQuery.sizeOf(context);
    var Size(:width, :height) = size;
    height -= kToolbarHeight;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: appBar(
          width: width,
          appBarTitle: 'Detail News',
          leftIcon: Icon(Icons.arrow_back),
          rightIcon: Icon(Icons.bookmark),
          onPressedLeftIcon: onPressedBackArrow,
          onPressedRightIcon: () {},
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: width * 0.95,
                  height: height * 0.4,
                  child:
                      widget.article.urlToImage != null
                          ? SizedBox(
                            child: Image.network(
                              widget.article.urlToImage!,
                              fit: BoxFit.fill,
                              width: width * 0.95,
                              height: height * 0.4,
                              errorBuilder:
                                  (context, error, stackTrace) => Image.asset(
                                    'assets/images/img_not_available.png',
                                    fit: BoxFit.fill,
                                    width: width * 0.95,
                                    height: height * 0.3,
                                  ),
                              loadingBuilder: (
                                context,
                                child,
                                loadingProgress,
                              ) {
                                if (loadingProgress == null) {
                                  return child; // Image loaded successfully
                                }
                                return SizedBox(
                                  width: width * 0.95,
                                  height: height * 0.4,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Color(0xff76FF92),
                                      ), // Change color
                                      backgroundColor:
                                          Colors.grey[200], // Background color
                                      strokeWidth: 4.0,
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                          : Image.asset(
                            'assets/images/img_not_available.png',
                            fit: BoxFit.fill,
                            width: width * 0.95,
                            height: height * 0.4,
                          ),
                ),
                Container(
                  width: width,
                  color: Color(0xff76FF92),
                  child: Center(
                    child: SizedBox(
                      width: width * 0.95,
                      child: Text(
                        widget.article.title ?? "Title not found",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: width * 0.95,
                  height: height * 0.4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: width * 0.95,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Source : ${widget.article.source.name}",
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Published at : $formattedDate",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 20,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width * 0.95,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Description',
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.article.description ?? "",
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width * 0.95,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _cleanContent(
                                widget.article.content ?? 'Content not found',
                              ),
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: _urlLauncher,
                              child: Text(
                                _cleanContent('Tap here to see more'),
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  color: Color(0xff76FF92),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
