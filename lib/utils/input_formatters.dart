import 'package:flutter/services.dart';

class AppInputFormatter {

  static final decimal = FilteringTextInputFormatter.allow(
    RegExp(r'^\d*\.?\d{0,3}'),
  );

  static final integer = FilteringTextInputFormatter.digitsOnly;

}