import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nearbuddy/chat_page.dart';
import 'package:nearbuddy/connection_success_card.dart';

class CustomListTile extends StatefulWidget {
  const CustomListTile({super.key});

  @override
  State<CustomListTile> createState() => _CustomListTileState();
}

class _CustomListTileState extends State<CustomListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Username'),
      subtitle: Text('Compatibility'),
      trailing: IconButton.filledTonal(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> ConnectionSuccessCard(title: 'username', message: 'message', compatibility: 'compatibility', onChatPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> ChatPage(userName: '',)));
        })));
      }, icon: Icon(CupertinoIcons.chat_bubble_text))
    );
  }
}
