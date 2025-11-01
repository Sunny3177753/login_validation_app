import 'package:flutter/material.dart';

class UIHelper {
  ///TextField
  static customTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required Widget suffixIcon,
    required TextInputType keyboardType,
    required bool obscureText,
  }) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        obscuringCharacter: '*',
        autocorrect: true,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          enabled: true,
          hintText: hintText,
          labelText: labelText,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            gapPadding: 20,
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              width: 2,
              color: Colors.red,
              style: BorderStyle.solid,
            ),
          ),
          errorBorder: OutlineInputBorder(
            gapPadding: 20,
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              width: 2,
              color: Colors.red,
              style: BorderStyle.solid,
            ),
          ),
        ),
      ),
    );
  }

  ///SnackBar
  static customSnackBar({required String message, required bool isError}) {
    return SnackBar(
      content: Text(
        message,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      backgroundColor: isError ? Colors.red : Colors.green,
      margin: EdgeInsets.all(5),
      duration: Duration(milliseconds: 1500),
      behavior: SnackBarBehavior.floating,
    );
  }

  ///Login - Signup Button
  static customElevatedButton({
    required VoidCallback onPressed,
    required String buttonName,
    required BuildContext context,
  }) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: SizedBox(
        height: 50,
        width: MediaQuery.of(context).size.width * .8,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            buttonName,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
