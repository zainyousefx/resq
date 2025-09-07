import 'package:flutter/material.dart';
import 'package:resqtraining/Features/auth/screens/login/widgets/login_form.dart';
import 'package:resqtraining/Features/auth/screens/login/widgets/login_header.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';
import '../../../../core/common/styles/spacing_styles.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: RSpacingStyles.paddingWithAppBarHeight,
        child: Column(
          children: [
            /// logo , Title & SubTitle
            RLoginHeader(dark: dark),

            /// Form
            const RLoginForm(),


          ],
        ),
      )),
    );
  }
}





