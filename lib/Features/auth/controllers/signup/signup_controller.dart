import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';

class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();


  ///variables
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

/// -- signup
Future<void> signup() async{
  try{
    //start loading
    RFullScreenLoader.openLoadingDialog('your information is processing...', RImages.docerAnimation);

    //check internet connectivity

    //form validation
    if(signupFormKey.currentState!.validate()) return;


    //privacy policy check

    //

  }
      catch(e){

      }
  finally{
    RFullScreenLoader.stopLoading();
  }
}

}