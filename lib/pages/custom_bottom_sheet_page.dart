import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomSheetPage extends StatefulWidget {
  const CustomBottomSheetPage({super.key});

  @override
  State<CustomBottomSheetPage> createState() => _CustomBottomSheetState();
}


class _CustomBottomSheetState extends State<CustomBottomSheetPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('底部表单'),
        leading: IconButton(
          onPressed: () => context.pop('/'),
          icon: Icon(Icons.arrow_back_ios)
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Center(
          child: OutlinedButton(
            onPressed: (){
              showModalBottomSheet(
                elevation: 2,
                isDismissible: false,
                context: context,
                builder: (context) {
                  return Container(
                    height: 400,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                                onPressed: () => context.pop(context), icon: Icon(Icons.close)
                            )
                          ],
                        )
                      ],
                    ),
                  );
                }
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(
                width: 1,
                color: Colors.deepPurple,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ),
            child: const Text('open bottom sheet!'),
          ),
        ),
      ),
    );
  }
}