import '../common/all_imports.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  static const String pageName = '/secondpage';

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  bool isTopHeadlines = true;
  bool isTechnology = false;
  bool isScience = false;
  bool isBusiness = false;
  bool isSports = false;
  bool isHealth = false;
  bool isEntertainment = false;
  bool isSearch = false;
  late Future<List<Article>> _selectedNews;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  TextEditingController searchController = TextEditingController();

  HeadlineApiSevice headlineApiService = HeadlineApiSevice();

  void onTapCategory(String category) {
    setState(() {
      isTopHeadlines = category == 'Top Headlines';
      isTechnology = category == 'Technology';
      isBusiness = category == 'Business';
      isEntertainment = category == 'Entertainment';
      isHealth = category == 'Health';
      isScience = category == 'Science';
      isSports = category == 'Sports';

      _selectedNews = newsCategories[category]!;
    });
  }

  String whichNewsToDisplay() {
    if (isTopHeadlines) {
      return 'Breaking News & Top Stories';
    } else if (isTechnology) {
      return 'Tech Innovations & Trends';
    } else if (isBusiness) {
      return "Today's Top Business Insights";
    } else if (isEntertainment) {
      return 'Entertainment Scoop & Gossip';
    } else if (isHealth) {
      return 'Wellness & Healthy Living Tips';
    } else if (isScience) {
      return 'Science News & Breakthroughs';
    } else {
      return 'Sports Action & Scores';
    }
  }

  late final Map<String, Future<List<Article>>> newsCategories = {
    'Top Headlines': headlineApiService.fetchTopHeadlines(),
    'Technology': headlineApiService.fetchTopHeadlines(category: 'technology'),
    'Business': headlineApiService.fetchTopHeadlines(category: 'business'),
    'Entertainment': headlineApiService.fetchTopHeadlines(
      category: 'entertainment',
    ),
    'Health': headlineApiService.fetchTopHeadlines(category: 'health'),
    'Science': headlineApiService.fetchTopHeadlines(category: 'science'),
    'Sports': headlineApiService.fetchTopHeadlines(category: 'sports'),
  };

  void onPressedMenuIcon() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  void initState() {
    super.initState();
    _selectedNews = headlineApiService.fetchTopHeadlines();
    searchController.addListener(() {
      setState(() {
        if (searchController.text != '') {
          if (isTopHeadlines) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              q: searchController.text,
            );
          } else if (isTechnology) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'technology',
              q: searchController.text,
            );
          } else if (isBusiness) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'business',
              q: searchController.text,
            );
          } else if (isEntertainment) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'entertainment',
              q: searchController.text,
            );
          } else if (isHealth) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'health',
              q: searchController.text,
            );
          } else if (isScience) {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'science',
              q: searchController.text,
            );
          } else {
            _selectedNews = headlineApiService.fetchTopHeadlinesWithQuery(
              category: 'sports',
              q: searchController.text,
            );
          }
        }
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> listOfWidget = [
      GestureDetector(
        onTap: () => onTapCategory('Top Headlines'),
        child: CategoryListTile(
          category: 'Top Headlines',
          isSelected: isTopHeadlines,
        ),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Technology'),
        child: CategoryListTile(
          category: 'Technology',
          isSelected: isTechnology,
        ),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Business'),
        child: CategoryListTile(category: 'Business', isSelected: isBusiness),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Sports'),
        child: CategoryListTile(category: 'Sports', isSelected: isSports),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Health'),
        child: CategoryListTile(category: 'Health', isSelected: isHealth),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Science'),
        child: CategoryListTile(category: 'Science', isSelected: isScience),
      ),
      GestureDetector(
        onTap: () => onTapCategory('Entertainment'),
        child: CategoryListTile(
          category: 'Entertainment',
          isSelected: isEntertainment,
        ),
      ),
    ];

    var size = MediaQuery.sizeOf(context);
    var Size(:width, :height) = size;
    height -= kToolbarHeight;
    height -= kBottomNavigationBarHeight;

    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        appBar: appBar(
          width: width,
          appBarTitle: "Today's News",
          leftIcon: Icon(Icons.menu),
          rightIcon: isSearch ? Icon(Icons.close) : Icon(Icons.search),
          isSearching: isSearch,
          searchController: searchController,
          onPressedLeftIcon: onPressedMenuIcon,
          onPressedRightIcon: () {
            setState(() {
              isSearch = !isSearch;
              if (!isSearch) {
                searchController.clear();
              }
            });
          },
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(width: width, height: height * 0.01),
                Container(
                  width: width,
                  height: 50,
                  color: Color(0xff76FF92),
                  child: CategoryListView(listOfWidgets: listOfWidget),
                ),
                SizedBox(width: width, height: 3),
                Divider(color: Colors.black, height: height * 0.01),

                FutureBuilder(
                  future: _selectedNews,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.none ||
                        snapshot.connectionState == ConnectionState.active ||
                        snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        width: width,
                        height: height * 0.98,
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xff76FF92),
                            ), // Change color
                            backgroundColor:
                                Colors.grey[200], // Background color
                            strokeWidth: 4.0,
                          ),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return SizedBox(
                        width: width,
                        height: height * 0.98,
                        child: Center(child: Text('Error ${snapshot.error}')),
                      );
                    } else {
                      if (snapshot.hasData) {
                        var response = snapshot.data;
                        return SizedBox(
                          width: width,
                          height: height * 0.98,
                          child: ListView.builder(
                            itemCount: response!.length + 1,
                            physics: ClampingScrollPhysics(),
                            itemBuilder:
                                (context, index) =>
                                    index == 0
                                        ? SizedBox(
                                          width: width,
                                          child: Padding(
                                            padding: EdgeInsets.all(5),
                                            child: Text(
                                              whichNewsToDisplay(),
                                              style: TextStyle(
                                                fontFamily: 'Outfit',
                                                fontSize: 30,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              softWrap: true,
                                            ),
                                          ),
                                        )
                                        : MasterListTile(
                                          width: width,
                                          height: height,
                                          imgUrl:
                                              response[index - 1].urlToImage,
                                          source:
                                              response[index - 1].source.name,
                                          title: response[index - 1].title,
                                          publishedAt:
                                              response[index - 1].publishedAt,
                                          article: response[index - 1],
                                        ),
                          ),
                        );
                      } else {
                        return Text("Something went wrong");
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
        drawer: AppDrawer(height: height, width: width),
      ),
    );
  }
}
