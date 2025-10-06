import 'package:flutter/material.dart';
import 'package:nearbuddy/chat_page.dart';
import 'package:nearbuddy/custom_list_tile.dart';
import 'package:nearbuddy/custom_providers.dart';
import 'package:provider/provider.dart';

import 'app_user.dart';

class DiscoverPersonListPage extends StatefulWidget {
  const DiscoverPersonListPage({super.key});

  @override
  State<DiscoverPersonListPage> createState() => _DiscoverPersonListPageState();
}

class _DiscoverPersonListPageState extends State<DiscoverPersonListPage> {

  UserProvider userProvider = UserProvider();

  late Future<List<AppUser>> _userList;

  @override
  void initState() {
    super.initState();

    userProvider = Provider.of<UserProvider>(context, listen: false);


    _userList = userProvider.fetchAllUsers();
    
    

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Discover People'),
      ),
        body: FutureBuilder<List<AppUser>>(
            future: _userList,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                print('is data null ${snapshot.hasData}');
                return const Center(child: Text('No users found'));
              }
              

              final users = snapshot.data!;

              return ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> ChatPage(userName: user.name!,)));
                    },
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ListTile(
                        title: Text(user.name!),
                        subtitle: Text(user.email!),
                      ),
                    ),
                  );
                },
              );
            })
    );
  }
}
