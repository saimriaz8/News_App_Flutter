import 'package:intl/intl.dart';
import 'package:news_app_flutter/common/all_imports.dart';
import 'package:news_app_flutter/pages/detailed_page.dart';

class MasterListTile extends StatelessWidget {
  final double width;
  final double height;
  final String? imgUrl;
  final String? source;
  final String? title;
  final String? publishedAt;
  final Article article;
  const MasterListTile({
    super.key,
    required this.width,
    required this.height,
    required this.imgUrl,
    required this.source,
    required this.title,
    required this.publishedAt,
    required this.article,
  });
  

  

  @override
  Widget build(BuildContext context) {
    void onTapMaster(){
    GoRouter.of(context).push(DetailedPage.pageName, extra: article);
  }

    String isoDate = publishedAt ?? "2025-05-16T14:37:00Z";
    DateTime parsedDate = DateTime.parse(isoDate);
    String formattedDate = DateFormat(
      'MMMM dd, yyyy – h:mm a',
    ).format(parsedDate.toLocal());

    return GestureDetector(
      onTap: onTapMaster,
      child: Padding(
        padding: EdgeInsets.all(5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            imgUrl != null
                ? SizedBox(
                  child: Image.network(
                    imgUrl!,
                    fit: BoxFit.fill,
                    width: width * 0.3,
                    height: 100,
                    errorBuilder:
                        (context, error, stackTrace) => Image.asset(
                          'assets/images/img_not_available.png',
                          fit: BoxFit.fill,
                          width: width * 0.3,
                          height: 100,
                        ),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child; // Image loaded successfully
                      }
                      return SizedBox(
                        width: width * 0.3,
                        height: 100,
                        child: Center(
                          child: CircularProgressIndicator(
                            value:
                                loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xff76FF92),
                            ), // Change color
                            backgroundColor: Colors.grey[200], // Background color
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
                  width: width * 0.3,
                  height: 100,
                ),
      
            SizedBox(
              width: width * 0.65,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    child: Text(
                      source ?? 'Source not found',
                      style: TextStyle(fontFamily: 'Outfit', color: Colors.grey),
                    ),
                  ),
                  Text(
                    title ?? 'title not found',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: true,
                  ),
                  FittedBox(
                    child: Text(
                      formattedDate,
                      style: TextStyle(
                        fontFamily: 'Outfit',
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
    );
  }
}
