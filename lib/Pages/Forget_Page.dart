import 'package:flutter/material.dart';
import 'package:regiseration_app/Widgets/Custom_Text_Field_Widgets.dart';

class ForgetPage extends StatelessWidget {
  const ForgetPage({super.key});
  static const String id = '/forget';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forget Page'),
        centerTitle: true,
        backgroundColor: Colors.black54,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Reset Password',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
            ),
            SizedBox(height: 40),
            CustomTextFieldWidgets(
              hint: 'Enter related Email',
              onChanged: (value) {},
            ),
            SizedBox(height: 35),

            ElevatedButton(
              onPressed: () {},
              child: Text('Send Code', style: TextStyle(fontSize: 24)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigoAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                minimumSize: Size(150, 55),
              ),
            ),
            SizedBox(height: 8),
            Text('I`ve an Account'),
            Text(
              '  Sign In',
              style: TextStyle(
                color: Colors.indigoAccent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
