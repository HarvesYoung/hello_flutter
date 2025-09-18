import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:go_router/go_router.dart';

class CustomEmailSenderPage extends StatefulWidget {
  const CustomEmailSenderPage({super.key});

  @override
  State<CustomEmailSenderPage> createState() => _CustomEmailSenderState();
}


class _CustomEmailSenderState extends State<CustomEmailSenderPage> {
  final key = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  bool _isSending = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(
          key: key,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Enter email...',
                  border: OutlineInputBorder()
                ),
              ),

              const SizedBox(height: 10,),

              TextFormField(
                controller: subjectController,
                decoration: InputDecoration(
                  hintText: 'Enter subject...',
                  border: OutlineInputBorder()
                ),
              ),

              const SizedBox(height: 10,),

              TextFormField(
                controller: bodyController,
                decoration: InputDecoration(
                  hintText: 'Enter body...',
                  border: OutlineInputBorder()
                ),
              ),
              
              const SizedBox(height: 20,),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          width: 1,
                          color: Colors.grey
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)
                        )
                      ),
                        onPressed:
                            _isSending ? null
                            :
                            () {
                              key.currentState!.save();
                              _handleSendEmail(emailController.text, subjectController.text, bodyController.text);

                              // clear th text fields after email sent
                              emailController.clear();
                              subjectController.clear();
                              bodyController.clear();
                            },
                        child: _isSending ? Row(
                          children: [
                            const Text('Submit'),
                            SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                strokeWidth: 1,
                                color: Colors.blue.shade600,
                              ),
                            )
                          ],
                        )
                      : const Text('Submit')
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  } // build() end


  void _handleSendEmail(String recipient, String subject, String body) async {
    setState(() => _isSending = true);
    final Email email = Email(
      body: body,
      subject: subject,
      recipients: [recipient],
      isHTML: false
    );
    try {
      await FlutterEmailSender.send(email);
    } catch(e) {
      debugPrint('e = ${e.toString()}');
    } finally {
      setState(() => _isSending = false);
    }
  } // _handleSendEmail() end
}