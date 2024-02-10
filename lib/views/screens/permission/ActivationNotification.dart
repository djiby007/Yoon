import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../provider/map/mapProvider.dart';
import '../../../repository/location_repository.dart';
import '../../../utils/constants.dart';
import '../../widgets/home_screen_widget/home_screen_widget.dart';
import '../home/HomeMapYoon.dart';


class ActivationNotifUI extends StatefulWidget {
  const ActivationNotifUI({super.key});

  @override
  State<ActivationNotifUI> createState() => _ActivationNotifUIState();
}

class _ActivationNotifUIState extends State<ActivationNotifUI> {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();




  @override
  void initState() {
    super.initState();
    var initializationSettingsAndroid = const AndroidInitializationSettings('@mipmap/ic_launcher');
    var initializationSettingsIOS = const IOSInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> _requestPermission() async {
    flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _showNotification() async {
    var androidDetails = const AndroidNotificationDetails(
      'channelId',
      'channelName',
      channelDescription: 'channelDescription',
      importance: Importance.high,
      priority: Priority.high,
    );
    var iosDetails = const IOSNotificationDetails();
    var generalNotificationDetails = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      'Test Notification',
      'This is a test notification',
      generalNotificationDetails,
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SvgPicture.asset('assets/svg/logoyoon.svg'),
              SizedBox(height: 20),
              SvgPicture.asset('assets/svg/notif.svg'),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      color: colorBackground,
                      fontSize: 40,
                      fontWeight: FontWeight.w100,
                      fontFamily: 'Outfit',
                    ),
                    children: [
                      TextSpan(text: "Ne ratez pas les  "),
                      TextSpan(
                        text: "mises à jour et nos promotions",
                        style: TextStyle(
                          fontSize: 40,
                          color: colorBackground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Mises à jours, Promotions avec nos partenaires, Bonus, les points et d’autres...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: colorBackground,
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: colorBackground),
                onPressed: () async {
                  await _requestPermission();
                  _showNotification();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider<MapProvider>(
                        create: (context) => MapProvider(locationRepository: LocationRepository()),
                        child: HomeScreenWidget(),
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Activer les notifications',
                  style: TextStyle(fontSize: 16, fontFamily: 'Outfit', color: colorWhite, height: 3),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: colorBacgroundIgnore),
                onPressed: () async {},
                child: const Text(
                  'Ignorer',
                  style: TextStyle(fontSize: 16, fontFamily: 'Outfit', color: colorBackground, height: 3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
