import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomRscreenPage extends StatelessWidget {
  const CustomRscreenPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('旋转屏幕'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          return orientation == Orientation.portrait
              ? const PortraitContent()
              : const LandscapeContent();
        },
      ),
    );
  }
}

class PortraitContent extends StatelessWidget {
  const PortraitContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text('PortraitContent', style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),)
        ],
      ),
    );
  }
}

class LandscapeContent extends StatelessWidget {
  const LandscapeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      color: Colors.yellow,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('LandscapeContent', style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),)
        ],
      ),
    );
  }
}