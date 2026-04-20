import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lowkey/pages/login_to_new_page.dart';
import 'package:lowkey/pages/register_page.dart';
import 'package:lowkey/widgets/input.dart';
import 'package:lowkey/widgets/language_dialog.dart';
import 'package:lucide_icons/lucide_icons.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: kToolbarHeight + MediaQuery.of(context).padding.top,
        actions: [
          IconButton(
            onPressed: () => {
              showDialog(
                context: context,
                builder: (_) => LanguageDialog(
                  selectedCode: 'ru',
                  onSelected: (code) {
                    print('Выбран язык: $code');
                  },
                ),
              ),
            },
            icon: Icon(LucideIcons.settings),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/icons/icon-2.png', width: 100, height: 200),
                const SizedBox(width: 10),
                Text(
                  "LOWKEY",
                  style: TextStyle(
                    color: Colors.green.shade400,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 300,
              height: 50,
              child: Input(
                isPassword: false,
                loginController: loginController,
                name: 'enter_login'.tr(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 300,
              height: 50,
              child: Input(
                isPassword: true,
                loginController: passwordController,
                name: 'enter_password'.tr(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
                minimumSize: const Size(300, 50),
                overlayColor: Colors.green.shade100,
                shadowColor: Colors.transparent,
                backgroundColor: Colors.green.shade600,
              ),
              onPressed: () => {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginToNewPage(),
                  ),
                ),
              },
              child: Text('login'.tr(), style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'dont_have_an_account'.tr(),
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.green.shade500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterPage(),
                      ),
                    ),
                  },
                  child: Text('create'.tr()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
