import 'package:news_app_flutter/common/all_imports.dart';
typedef OnPressedIcon = void Function ();

PreferredSizeWidget? appBar({required double width, required String appBarTitle, required Icon leftIcon, required Icon rightIcon, required OnPressedIcon onPressedLeftIcon, required OnPressedIcon onPressedRightIcon, bool ?isSearching, TextEditingController ?searchController}){
  return PreferredSize(
      preferredSize: Size.fromHeight(80),
      child: SizedBox(
        width: width,
        height: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Divider(color: Colors.black, height: 2.0),
            SizedBox(
              width: width,
              height: 65,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.grey,
                        width: 1,
                      ), // Border color and width
                    ),
                    child: IconButton(onPressed: onPressedLeftIcon, icon: leftIcon),
                  ),
                  isSearching ?? false
            ? SizedBox(
              width: width * 0.6,
              child: TextField(
                controller: searchController,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: TextStyle(fontFamily: 'Outfit'),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black))
                ),
              ),
            ): SizedBox(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FittedBox(
                          child: Text(
                            appBarTitle,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Outfit',
                            ),
                          ),
                        ),
                        FittedBox(
                          child: Text(
                            '$currentDay, $currentDate',
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Outfit',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.grey,
                        width: 1,
                      ), // Border color and width
                    ),
                    child: IconButton(
                      onPressed: onPressedRightIcon,
                      icon: rightIcon,
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: Colors.black, height: 2.0),
          ],
        ),
      ),
    );
}