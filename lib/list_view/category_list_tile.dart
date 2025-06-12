import 'package:news_app_flutter/common/all_imports.dart';

class CategoryListTile extends StatelessWidget {
  final String category;
  final bool isSelected;
  const CategoryListTile({
    super.key,
    required this.category,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    child: Text(
                      category,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  isSelected
                      ? Text('•', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20))
                      : Text(''),
                ],
              ),
            ),
          ),
          Container(width: 2, height: 25, color: Colors.black),
        ],
      ),
    );
  }
}
