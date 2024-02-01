import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../widgets/constants.dart';
import '../../../widgets/permissionHandler/NotificationPermissionHandler.dart';

class ActivationNotifUI extends StatefulWidget {
  const ActivationNotifUI({super.key});

  @override
  State<ActivationNotifUI> createState() => _ActivationNotifUIState();
}

class _ActivationNotifUIState extends State<ActivationNotifUI> {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();




  @override
  void initState() {
    super.initState();
  }





  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'assets/LogoYoon.png',
              width: 100,
              height: 100,
            ),
            SizedBox(
              height: 20,
            ),
            Image.asset(
              'assets/icon_notification.png',
              width: 100,
              height: 100,
            ),
            SizedBox(
              height: 50,
            ),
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
                    TextSpan(
                      text: "Ne ratez pas les  ",
                    ),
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
            const SizedBox(
              height: 20,
            ),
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
              style: ElevatedButton.styleFrom(backgroundColor: colorBackground,),
              onPressed: () {
                /*  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const AuthName()),
                );*/
              },
              child: const Text(
                'Activer les notifications',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorWhite,height: 3),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: colorBacgroundIgnore,),
              onPressed: () async {
                bool granted = await NotificationPermissionHandler
                    .requestNotificationPermission();
                if (granted) {

                  print("permission"+ granted.toString());
                  // La permission a été accordée
                  // Vous pouvez ici déclencher la logique pour activer les notifications
                  // Par exemple, initialisez le plugin de notifications et planifiez une notification
                } else {
                  // La permission a été refusée
                  // Vous pouvez ici afficher un message à l'utilisateur ou gérer d'une autre manière
                }
                /*  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreenYoon()),
                );*/
              },
              child: const Text(
                'Ignorer',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorBackground,height: 3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
