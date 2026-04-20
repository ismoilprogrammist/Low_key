import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lowkey/widgets/hobby_dialog.dart';
import 'package:lowkey/widgets/input.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('user_registration'.tr()),
        shape: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 50,
              child: Input(
                isPassword: false,
                loginController: fullnameController,
                name: 'enter_full_name'.tr(),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 300,
              height: 50,
              child: Input(
                isPassword: false,
                loginController: emailController,
                name: 'enter_email'.tr(),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 300,
              height: 50,
              child: Input(
                isPassword: true,
                loginController: passwordController,
                name: 'enter_password'.tr(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
                minimumSize: Size(300, 50),
                overlayColor: Colors.green.shade100,
                shadowColor: Colors.transparent,
                backgroundColor: Colors.green.shade600,
              ),
              onPressed: () => {
                showDialog(
                  context: context,
                  builder: (_) => HobbyDialog(
                    selectedCodes: const [],
                    onSelected: (codes) {
                      print('Выбраны: $codes');
                    },
                  ),
                ),
              },
              child: Text(
                'create_an_account'.tr(),
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
