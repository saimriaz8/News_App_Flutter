import 'package:news_app_flutter/common/all_imports.dart';

class CategoryListView extends StatelessWidget {
  final List<Widget> listOfWidgets;
  const CategoryListView({super.key, required this.listOfWidgets});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount: listOfWidgets.length, itemBuilder: (context, index) => listOfWidgets[index], scrollDirection: Axis.horizontal,);
  }
}