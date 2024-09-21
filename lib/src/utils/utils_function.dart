import 'dart:async';
import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/core/netwok/network_info.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

/* StreamTransformer<QuerySnapshot<Map<String, dynamic>>, List<T>> transformer<T>(
    T Function(Map<String, dynamic> json) fromJson) {
  return StreamTransformer<QuerySnapshot<Map<String, dynamic>>,
      List<T>>.fromHandlers(
    handleData: (QuerySnapshot data, EventSink<List<T>> sink) {
      List snaps =
          data.docs.map((doc) => {'id': doc.id, 'data': doc.data()}).toList();
      final values = snaps.map((json) {
        return fromJson(json);
      }).toList();

      sink.add(values);
    },
  );
}

StreamTransformer<DocumentSnapshot<Map<String, dynamic>>, T>
    documentTransformer<T>(T Function(Map<String, dynamic> json) fromJson) {
  return StreamTransformer<DocumentSnapshot<Map<String, dynamic>>,
      T>.fromHandlers(
    handleData: (DocumentSnapshot data, EventSink<T> sink) {
      var snaps = {'id': data.id, 'data': data.data()};

      final values = fromJson(snaps);
      sink.add(values);
    },
  );
}
 */

Future<DateTime?> chooseDate(BuildContext context) async {
  DateTime? dateFilter = DateTime.now();

  await showCupertinoModalPopup(
      barrierColor: Colors.white,
      context: context,
      builder: (context) => Scaffold(
          body: Container(
              margin: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 30),
              child: Column(children: [
                Padding(
                    padding: EdgeInsets.only(
                        top: MediaQuery.of(context).padding.top + 10),
                    child: Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded)))),
                Expanded(
                    child: CupertinoDatePicker(
                        initialDateTime: dateFilter,
                        onDateTimeChanged: (value) {
                          dateFilter = value;
                        },
                        dateOrder: DatePickerDateOrder.mdy,
                        mode: CupertinoDatePickerMode.date)),
                ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 30)),
                    child: const Text('OK',
                        style: TextStyle(fontSize: 16, color: Colors.white)))
              ]))));
  return dateFilter;
}

Future<DateTime?> chooseDateTime(BuildContext context) async {
  DateTime? dateFilter = DateTime.now();

  await showCupertinoModalPopup(
      barrierColor: Colors.white,
      context: context,
      builder: (context) => Scaffold(
          body: Container(
              margin: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 30),
              child: Column(children: [
                Padding(
                    padding: EdgeInsets.only(
                        top: MediaQuery.of(context).padding.top + 10),
                    child: Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded)))),
                Expanded(
                    child: CupertinoDatePicker(
                        use24hFormat: true,
                        initialDateTime: dateFilter,
                        onDateTimeChanged: (value) {
                          dateFilter = value;
                        },
                        dateOrder: DatePickerDateOrder.mdy,
                        mode: CupertinoDatePickerMode.dateAndTime)),
                ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 30)),
                    child: const Text('OK',
                        style: TextStyle(fontSize: 16, color: Colors.white)))
              ]))));
  return dateFilter;
}

String formatDate(
    {required DateTime date, required bool withTime, String? locale}) {
  if (withTime) {
    return DateFormat('dd/MM/y HH:mm', locale).format(date);
  }
  return DateFormat('EEEE, dd MMMM', locale).format(date);
}

String twoDigits(int n) => n.toString().padLeft(2, '0');

String formatTimeFormDuraiton(Duration duration) {
  final twoDigitMinut = twoDigits(duration.inMinutes.remainder(60));
  final twoDigitSecond = twoDigits(duration.inSeconds.remainder(60));
  return '$twoDigitMinut:$twoDigitSecond';
}

void showMessageToast(
  BuildContext context,
  String? errorMessage,
) {
  Flushbar(
    title: 'Connexion internet',
    message: errorMessage,
    duration: const Duration(seconds: 3),
    flushbarStyle: FlushbarStyle.FLOATING,
    backgroundColor: Colors.red.shade600,
    borderRadius: BorderRadius.circular(20),
    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
    margin: const EdgeInsets.all(20),
    flushbarPosition: FlushbarPosition.TOP,
  ).show(context);
}

void onConnectedAction(
    {required BuildContext context, required Function fun}) async {
  var isConnected = await sl<NetworkInfo>().isConnected;
  var hasConnectivity = await sl<NetworkInfo>().hasConnectivity;

  if (isConnected && hasConnectivity) {
    fun();
  } else {
    String? errorMsg;
    if (!isConnected) {
      errorMsg = 'Vous n\'etes pas connecter à internet';
    } else if (!hasConnectivity) {
      errorMsg =
          'Connexion faible ou instable, vérifiez l\'état de votre connexion pour continuer';
    }
    // ignore: use_build_context_synchronously
    showMessageToast(context, errorMsg);
  }
}

Future showModal(
    {required BuildContext context, required Widget child, double? height}) {
  return showModalBottomSheet(
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      context: context,
      builder: (context) => Container(
          height: height ?? 70.h,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 5,
              left: 16,
              right: 16),
          padding: EdgeInsets.only(top: 6, bottom: 18, left: 16, right: 16),
          child: Column(children: [
            Container(
                width: 44,
                height: 4,
                decoration: ShapeDecoration(
                    color: Color(0xFFD7D7D7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)))),
            SizedBox(height: 17),
            Expanded(child: child)
          ])));
}

Future showModalTransparent(
    {required BuildContext context, required Widget child, double? height}) {
  return showModalBottomSheet(
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      context: context,
      builder: (context) => Container(
          height: height ?? 70.h,
          width: double.infinity,
          margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 5),
          child: child));
}

/* permissionHandler(
    BuildContext context, Permission permission, VoidCallback callback) async {
  final status = await permission.request();

  if ((status.isDenied || status.isPermanentlyDenied) && context.mounted) {
    showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
                title: Text(AppLocalizations.of(context)!.permissionTitle),
                content: Text(AppLocalizations.of(context)!
                    .permissionDesc(permission.toString())),
                actions: [
                  CupertinoDialogAction(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel')),
                  CupertinoDialogAction(
                      onPressed: () {
                        Navigator.pop(context);
                        openAppSettings();
                      },
                      child: const Text('Settings'))
                ]));
  }
  if (status == PermissionStatus.granted) {
    callback();
  }
}
 */

//! get device info
Future<Map<String, String>> getDeviceInfo(
    DeviceInfoPlugin deviceInfoPlugin) async {
  String deviceModel;
  String deviceBrand;

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
    deviceModel = androidInfo.model;
    deviceBrand = androidInfo.brand;
  } else if (Platform.isIOS) {
    IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
    deviceModel = iosInfo.utsname.machine;
    deviceBrand = "Apple";
  } else {
    // Autres plateformes ou valeurs par défaut
    deviceModel = "Unknown";
    deviceBrand = "Unknown";
  }

  return {"Device-Model": deviceModel, "Device-Brand": deviceBrand};
}
