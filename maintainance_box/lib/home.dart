import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Text('Whatsapp'),
          centerTitle: false,
          backgroundColor: Colors.teal,
          bottom: TabBar(
            labelColor: Colors.white,
            tabs: [
              Tab(child: Icon(Icons.camera_alt)),
              Tab(child: Text('Chats')),
              Tab(child: Text('Status')),
              Tab(child: Text('Calls')),
            ],
          ),

          actions: [
            Icon(Icons.search),
            SizedBox(width: 10),
            PopupMenuButton(
              icon: Icon(Icons.more_vert_outlined),
              itemBuilder: (context) => [
                PopupMenuItem(value: 1, child: Text('New Group')),
                PopupMenuItem(value: 2, child: Text('Settings')),
                PopupMenuItem(value: 3, child: Text('Logout')),
              ],
            ),
            SizedBox(width: 10),
          ],
        ),

        body: TabBarView(
          children: [
            Text("camera"),
            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://images.pexels.com/photos/19141887/pexels-photo-19141887.jpeg',
                    ),
                  ),
                  title: Text("Tommy"),
                  subtitle: Text("How was your days?"),
                  trailing: Text("10:59 pm"),
                );
              },
            ),

            ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("New Updates"),
                        ),
                        ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.green, width: 3),
                            ),
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(
                                'https://images.pexels.com/photos/31131695/pexels-photo-31131695.jpeg',
                              ),
                            ),
                          ),
                          title: Text("Baber"),
                          subtitle: Text("35m ago"),
                        ),
                      ],
                    ),
                  );
                } else {
                  return ListTile(
                    leading: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green, width: 3),
                      ),
                      child: CircleAvatar(
                        backgroundImage: NetworkImage(
                          'https://images.pexels.com/photos/31131695/pexels-photo-31131695.jpeg',
                        ),
                      ),
                    ),
                    title: Text("Baber"),
                    subtitle: Text("35m ago"),
                  );
                }
              },
            ),

            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://images.pexels.com/photos/6207058/pexels-photo-6207058.jpeg',
                    ),
                  ),
                  title: Text("Professor"),
                  subtitle: Text(
                    index % 2 == 0
                        ? "You missed audio call"
                        : "You have missed video call",
                  ),
                  trailing: Icon(
                    index % 2 == 0 ? Icons.phone : Icons.video_call,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
