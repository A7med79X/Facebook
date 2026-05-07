import 'package:facebook/Column_widget.dart';
import 'package:facebook/FacebookColor.dart';
import 'package:facebook/Home_Screen_widget.dart';
import 'package:facebook/login_Widget.dart';
import 'package:facebook/model/List_post.dart';
import 'package:flutter/material.dart';

class Home_Screen extends StatelessWidget {
  static const String HomeName = 'Home';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: const Text(
            "Facebook",
            style: TextStyle(
              color: FacebookColor.blue,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Image.asset(
                "assets/icons/Messenger.png",
                width: 26,
                height: 26,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset(
                "assets/icons/Search.png",
                width: 26,
                height: 26,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset(
                "assets/icons/plus-circle.png",
                width: 26,
                height: 26,
              ),
            ),
          ],
          bottom: TabBar(
            tabs: <Widget>[
              Tab(
                child: Image.asset(
                  'assets/icons/Vector(2).png',
                  width: 23,
                  height: 25,
                ),
              ),

              Tab(
                child: Image.asset(
                  'assets/icons/Group 17.png',
                  width: 30,
                  height: 25,
                ),
              ),

              Tab(
                child: Image.asset(
                  'assets/icons/Store.png',
                  width: 26,
                  height: 26,
                ),
              ),

              Tab(
                child: Image.asset(
                  'assets/icons/Profile.png',
                  width: 30,
                  height: 30,
                ),
              ),

              Tab(
                child: Image.asset(
                  'assets/icons/Notification.png',
                  width: 28,
                  height: 28,
                ),
              ),

              Tab(
                child: CircleAvatar(
                  radius: 15,
                  backgroundImage: AssetImage('assets/images/M.jpg'),
                ),
              ),
            ],
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsetsGeometry.all(12),
                    child: LoginWidgetState(
                      errorBorder: false,
                      filled: false,
                      cursor: true,
                      side: BorderSide(
                        width: 0,
                        color: FacebookColor.background,
                      ),
                      radius: BorderRadius.circular(0),
                      title: "What’s in Your Mind?",
                      fillColor: FacebookColor.gray,
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: Image.asset('assets/images/Photos.png'),
                      ),
                      prefixIcon: CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/Ellipse2.png',
                        ),
                      ),
                      borderRadius: false,
                      isBorder: true,
                    ),
                  ),
                  Divider(
                    height: 2,
                    color: FacebookColor.gray,
                    radius: BorderRadius.circular(2),
                    thickness: 2,
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 220,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return HomeScreenWidget();
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          ClipRRect(
                            child: Image.asset(ListPost.name[index].image),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 8,
                            ),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                ListPost.name[index].profileImage,
                              ),
                              radius: 20,
                              backgroundColor: FacebookColor.blue,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  itemCount: ListPost.name.length,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ColumnWidget(),
                childCount: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
