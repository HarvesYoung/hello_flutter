import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key});


  @override
  State<MyHomePage> createState() => MyHomeStatePage();
}


class MyHomeStatePage extends State<MyHomePage> {


  final List<Map<String, dynamic>> listItems = [
    {
      "title": '底部表单',
      "subtitle": '实现底部表单(Bottom Sheet)',
      "avatarIcon": Icons.add,
      "destination": "/bottomSheet"
    },
    {
      "title": '发送邮件',
      "subtitle": '自定义发送邮件',
      "avatarIcon": Icons.add,
      "destination": "/emailSender"
    },
    {
      "title": '旋转屏幕',
      "subtitle": '水平与垂直切换',
      "avatarIcon": Icons.add,
      "destination": "/rsceen"
    },
  ];

  // todo flutter_native_splash

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('列表', style: TextStyle(

        ),),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: listItems.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(
                  width: 1,
                  color: Colors.grey.shade200
                ))
              ),
              child: ListTile(
                title: Text(listItems[index]["title"]),
                leading: Icon(listItems[index]["avatarIcon"]),
                trailing: Icon(Icons.arrow_right, color: Colors.grey.shade400,),
                isThreeLine: true,
                subtitle: Text(listItems[index]["subtitle"], style: TextStyle(
                  fontSize: 12
                ),),
                dense: true,
                splashColor: Colors.transparent,
                onTap: () => _handleGoRouter(context, listItems[index]["destination"]),
              ),
            );
          },
        ),
      ),
    );
  }


  void _handleGoRouter(BuildContext context, String destination) {
    context.push(destination);
  }
}