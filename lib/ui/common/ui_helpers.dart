import 'dart:math';

import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'string_helpers.dart';
import 'package:intl/intl.dart';

const labelColor = Color.fromRGBO(15, 6, 102, 1);
const choicesColor = Color.fromRGBO(36, 13, 245, 1);
const labelSize = 14.0;
const cardColor = Colors.blueGrey;
const boldText = TextStyle(fontWeight: FontWeight.bold);
const boldTitle = TextStyle(
    fontWeight: FontWeight.bold, fontSize: 20, color: Colors.lightBlue);
const formTextStyle = TextStyle(fontSize: 16);

dynamic defaultBoxDecoration = BoxDecoration(
  border: Border.all(
    color: Colors.lightBlue,
  ),
  borderRadius: BorderRadius.circular(20),
);

DateFormat indiaDateFormat = DateFormat('dd-mm-yyyy hh:mm');

const double _tinySize = 5.0;
const double _smallSize = 10.0;
const double _mediumSize = 25.0;
const double _largeSize = 50.0;
const double _massiveSize = 120.0;

const Widget horizontalSpaceTiny = SizedBox(width: _tinySize);
const Widget horizontalSpaceSmall = SizedBox(width: _smallSize);
const Widget horizontalSpaceMedium = SizedBox(width: _mediumSize);
const Widget horizontalSpaceLarge = SizedBox(width: _largeSize);

const Widget verticalSpaceTiny = SizedBox(height: _tinySize);
const Widget verticalSpaceSmall = SizedBox(height: _smallSize);
const Widget verticalSpaceMedium = SizedBox(height: _mediumSize);
const Widget verticalSpaceLarge = SizedBox(height: _largeSize);
const Widget verticalSpaceMassive = SizedBox(height: _massiveSize);

const EdgeInsets standardPadding = EdgeInsets.all(8.0);
const Color mandatoryFormFieldColor = Color.fromRGBO(206, 244, 162, 1);
const Color disabledFormFieldColor = Colors.grey;

Widget spacedDivider = const Column(
  children: <Widget>[
    verticalSpaceMedium,
    Divider(color: Colors.blueGrey, height: 5.0),
    verticalSpaceMedium,
  ],
);

Widget verticalSpace(double height) => SizedBox(height: height);

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

double screenHeightFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenHeight(context) - offsetBy) / dividedBy, max);

double screenWidthFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenWidth(context) - offsetBy) / dividedBy, max);

double halfScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 2);

double thirdScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 3);

double quarterScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 4);

double getResponsiveHorizontalSpaceMedium(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 10);
double getResponsiveSmallFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 14, max: 15);

double getResponsiveMediumFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 16, max: 17);

double getResponsiveLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 21, max: 31);

double getResponsiveExtraLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 25);

double getResponsiveMassiveFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 30);

double getResponsiveFontSize(BuildContext context,
    {double? fontSize, double? max}) {
  max ??= 100;

  var responsiveSize = min(
      screenWidthFraction(context, dividedBy: 10) * ((fontSize ?? 100) / 100),
      max);

  return responsiveSize;
}

Future<void> photoDenied(BuildContext context) async => await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Photo access required'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                  'Open settings to allow access',
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Settings'),
              onPressed: () async {
                await AppSettings.openAppSettings();
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );

Future<void> cameraDenied(BuildContext context) async => await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Camera access required'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                  'Open settings to allow access',
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Settings'),
              onPressed: () async {
                await AppSettings.openAppSettings();
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );

Widget buildDropdownField({
  required String formControlName,
  required String label,
  required List<String> itemsList,
  void Function(FormControl<String>)? onChanged,
  bool isMandatory = false,
}) {
  return Padding(
    padding: standardPadding,
    child: ReactiveDropdownField(
      formControlName: formControlName,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: label,
        fillColor: (isMandatory) ? mandatoryFormFieldColor : Colors.white,
        filled: true,
      ),
      items: [
        ...itemsList.map(
          (elem) => DropdownMenuItem(
            value: elem,
            child: Text(TranslateMap.lookupEnum(elem)),
          ),
        ),
      ],
      onChanged: onChanged,
    ),
  );
}

Widget buildTextField({
  required String formControlName,
  required String label,
  TextInputType? keyboardType,
}) {
  return Padding(
    padding: standardPadding,
    child: ReactiveTextField(
      formControlName: formControlName,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        label: Text(label),
      ),
      keyboardType: keyboardType,
    ),
  );
}

Widget buildCheckboxField({
  required String formControlName,
  required String label,
  bool value = false,
}) {
  return Padding(
    padding: standardPadding,
    child: ReactiveCheckboxListTile(
        formControlName: formControlName, title: Text(label)),
  );
}

Widget buildNumberField({
  required String formControlName,
  required String label,
  int value = 0,
  bool isMandatory = false,
}) {
  return Padding(
    padding: standardPadding,
    child: ReactiveTextField(
      formControlName: formControlName,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: label,
        fillColor: (isMandatory) ? mandatoryFormFieldColor : Colors.white,
        filled: true,
      ),
      keyboardType: TextInputType.number,
    ),
  );
}

HeaderBuilder headerImage(String assetName) {
  return (context, constraints, _) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Image.asset(assetName),
    );
  };
}

HeaderBuilder headerIcon(IconData icon) {
  return (context, constraints, shrinkOffset) {
    return Padding(
      padding: const EdgeInsets.all(20).copyWith(top: 40),
      child: Icon(
        icon,
        color: Colors.blue,
        size: constraints.maxWidth / 4 * (1 - shrinkOffset),
      ),
    );
  };
}

SideBuilder sideImage(String assetName) {
  return (context, constraints) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(constraints.maxWidth / 4),
        child: Image.asset(assetName),
      ),
    );
  };
}

SideBuilder sideIcon(IconData icon) {
  return (context, constraints) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Icon(
        icon,
        color: Colors.blue,
        size: constraints.maxWidth / 3,
      ),
    );
  };
}

String printDate(DateTime? date) {
  if (date == null) {
    return '';
  }
  return indiaDateFormat.format(date);
}
