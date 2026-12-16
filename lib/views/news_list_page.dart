import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/news_list_provider.dart';
import '../models/post.dart';

import 'public_pen_page.dart';
import 'profile_page.dart';
import 'map_page.dart';

class NewsListPage extends StatefulWidget {
  const NewsListPage({super.key});

  @override
  State<NewsListPage> createState() => _NewsListPageState();
}

class _NewsListPageState extends State<NewsListPage> {
  final ScrollController _scrollController =
  ScrollController();

  int selectedBottomIndex = 0;

  bool _initialLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialLoaded) {
      _initialLoaded = true;

      Future.microtask(() {
        context
            .read<NewsListProvider>()
            .loadPosts(resetPage: true);
      });
    }
  }

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final provider =
      context.read<NewsListProvider>();

      if (_scrollController.position.pixels >=
          _scrollController
              .position.maxScrollExtent -
              200 &&
          !provider.isLoadingMore &&
          provider.hasMoreData) {
        provider.loadMore();
      }
    });
  }


  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  //------------------------------------------
  // NEWS CARD
  //------------------------------------------
  Widget buildNewsCard(Post item) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius:
        BorderRadius.circular(15),
        onTap: () {},
        child: Padding(
          padding:
          const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 110,
                height: 90,
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius:
                  BorderRadius.circular(
                    12,
                  ),
                ),
                child: const Icon(
                  Icons.newspaper,
                  size: 40,
                  color: Colors.red,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow:
                      TextOverflow
                          .ellipsis,
                      style:
                      const TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(
                      item.description,
                      maxLines: 2,
                      overflow:
                      TextOverflow
                          .ellipsis,
                      style:
                      const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Container(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration:
                      BoxDecoration(
                        color:
                        Colors.red.shade50,
                        borderRadius:
                        BorderRadius
                            .circular(
                          20,
                        ),
                      ),
                      child: Text(
                        item.category,
                        style:
                        const TextStyle(
                          fontSize: 11,
                          color:
                          Colors.red,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsListProvider>(
      builder:
          (context, provider, child) {
        return Scaffold(
          backgroundColor: Colors.white,

          //--------------------------------
          // DRAWER
          //--------------------------------
          drawer: Drawer(
            child: ListView(
              children: const [
                DrawerHeader(
                  decoration:
                  BoxDecoration(
                    color: Colors.black,
                  ),
                  child: Center(
                    child: Text(
                      "THE PINN",
                      style: TextStyle(
                        color:
                        Colors.red,
                        fontSize: 24,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          //--------------------------------
          // APP BAR
          //--------------------------------
          appBar: AppBar(
            backgroundColor:
            Colors.black,
            centerTitle: true,
            elevation: 0,

            title: const Text(
              "THE PINN",
              style: TextStyle(
                color: Colors.red,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.search,
                  color: Colors.red,
                ),
              ),

              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.person,
                  color: Colors.red,
                ),
              ),
            ],
          ),

          //--------------------------------
          // BODY
          //--------------------------------
          body: Column(
            children: [
              //--------------------------------
              // CATEGORY CHIPS
              //--------------------------------
              SizedBox(
                height: 65,
                child: ListView.builder(
                  scrollDirection:
                  Axis.horizontal,
                  padding:
                  const EdgeInsets
                      .all(10),
                  itemCount: provider
                      .categories.length,
                  itemBuilder:
                      (context, index) {
                    final category =
                    provider.categories[
                    index];

                    final selected =
                        provider
                            .selectedCategory ==
                            category;

                    return Padding(
                      padding:
                      const EdgeInsets
                          .only(
                          right:
                          8),
                      child: ChoiceChip(
                        showCheckmark: false,

                        label: Text(
                          category,
                          style: TextStyle(
                            color: selected
                                ? Colors.white
                                : Colors.black,
                            fontWeight:
                            FontWeight.w500,
                          ),
                        ),

                        selected: selected,

                        selectedColor: Colors.red,

                        backgroundColor:
                        Colors.grey.shade100,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(25),
                        ),

                        onSelected: (_) {
                          provider.selectCategory(
                            category,
                          );
                        },
                      ),
                    );
                  },
                ),
              ),

              //--------------------------------
              // NEWS LIST
              //--------------------------------
              Expanded(
                child:
                RefreshIndicator(
                  color: Colors.red,

                  onRefresh: () async {
                    await Future.any([
                      provider.refreshPosts(),
                      Future.delayed(
                        const Duration(seconds: 3),
                      ),
                    ]);
                  },

                  // onRefresh: () async {
                  //   await provider
                  //       .refreshPosts();
                  // },


                  child: provider.isBusy &&
                      provider.newsItems.isEmpty &&
                      !provider.isRefreshing
                      ? const Center(
                    child:
                    CircularProgressIndicator(
                      color:
                      Colors.red,
                    ),
                  )

                  //--------------------------------
                  // EMPTY DATA
                  //--------------------------------
                      : provider.newsItems.isEmpty
                      ? ListView(
                    physics:
                    const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 180),

                      Icon(
                        Icons.article_outlined,
                        size: 70,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 15),

                      Center(
                        child: Text(
                          "ఈ కేటగిరీలో కథనాలు లేవు",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: 8),

                      Center(
                        child: Text(
                          "Pull down to refresh",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  )

                  //--------------------------------
                  // NEWS DATA
                  //--------------------------------
                      : ListView.builder(
                    controller:
                    _scrollController,

                    itemCount:
                    provider
                        .newsItems
                        .length +
                        1,

                    itemBuilder:
                        (context,
                        index) {
                          if (index ==
                              provider.newsItems.length) {
                            return provider.isLoadingMore
                                ? const Padding(
                              padding:
                              EdgeInsets.all(20),
                              child: Center(
                                child:
                                CircularProgressIndicator(
                                  color: Colors.red,
                                ),
                              ),
                            )
                                : const SizedBox();
                          }

                      final item =
                      provider.newsItems[
                      index];

                      return buildNewsCard(
                        item,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),

          //--------------------------------
          // MAP BUTTON
          //--------------------------------
          floatingActionButton:
          FloatingActionButton(
            backgroundColor:
            Colors.red,

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MapPage(),
                ),
              );
            },

            child: const Icon(
              Icons.map,
              color: Colors.white,
            ),
          ),

          floatingActionButtonLocation:
          FloatingActionButtonLocation
              .centerDocked,

          //--------------------------------
          // BOTTOM NAVIGATION
          //--------------------------------
          bottomNavigationBar:
          NavigationBar(
            selectedIndex:
            selectedBottomIndex,

            // onDestinationSelected:
            //     (index) {
            //   setState(() {
            //     selectedBottomIndex =
            //         index;
            //   });
            // },
            onDestinationSelected: (index) async {
              setState(() {
                selectedBottomIndex = index;
              });

              switch (index) {

              // THE PINN
                case 0:
                  await _launchUrl(
                    "https://www.google.com",
                  );
                  break;

              // YOUTUBE
                case 1:
                  await _launchUrl(
                    "https://www.youtube.com/@YourChannelName",
                  );
                  break;

              // PUBLIC PEN PAGE
                case 2:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PublicPenPage(),
                    ),
                  );
                  break;

              // PROFILE PAGE
                case 3:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfilePage(),
                    ),
                  );
                  break;
              }
            },




            destinations: const [
              NavigationDestination(
                icon:
                Icon(Icons.public),
                label: "The PINN",
              ),

              NavigationDestination(
                icon: Icon(
                  Icons.play_circle,
                ),
                label: "YouTube",
              ),

              NavigationDestination(
                icon: Icon(Icons.edit),
                label: "Public Pen",
              ),

              NavigationDestination(
                icon:
                Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        );
      },
    );
  }
}