import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_client_mobile/src/core/local/local_storage.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/authenticate_bloc/authenticate_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/ui/home_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/launcher_splash.dart';
import 'package:flutter_client_mobile/src/presentation/screens/on_board/ui/on_board_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:upgrader/upgrader.dart';

class App extends StatelessWidget {
  const App({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) {
            var authenticateBloc = sl<AuthenticateBloc>();
            return authenticateBloc;
          }),

          /* 
          ChangeNotifierProvider(create: (context) => sl<ChatProvider>()),
          ChangeNotifierProvider(
              create: (context) => sl<NotificationProvider>()) */
        ],
        child: ValueListenableBuilder(
            valueListenable: sl<LocalStorage>().language,
            builder: (context, value, child) {
              return Sizer(
                  builder: (context, orientation, deviceType) => MaterialApp(
                      title: 'Yoon app client',
                      debugShowCheckedModeBanner: false,
                      navigatorKey: navigatorKey,
                      theme: ThemeData(
                          // backgroundColor: const Color(0xfff7f7f7),
                          dividerColor: Color(0xFFE8EAE9),
                          dividerTheme: DividerThemeData(
                              thickness: 1, color: Color(0xFFE8EAE9)),
                          appBarTheme: const AppBarTheme(
                              color: Colors.transparent,
                              systemOverlayStyle: SystemUiOverlayStyle(
                                  statusBarColor: // Color(0xFF15CF74),
                                      Colors.black26,
                                  systemNavigationBarColor:
                                      Color.fromARGB(36, 86, 110, 208),
                                  statusBarBrightness: Brightness.light,
                                  statusBarIconBrightness: Brightness.light),
                              titleTextStyle: TextStyle(
                                  color: Color(0xFF1C2240),
                                  fontSize: 24,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0.04,
                                  letterSpacing: -0.36),
                              elevation: 0,
                              iconTheme: IconThemeData(
                                  color: Colors.black, size: 27.33)),
                          primaryColorLight: const Color(0xFFffffff),
                          primaryColor: const Color(0xFF15CF74),
                          colorScheme: const ColorScheme.light(
                              background: Color(0xfff7f7f7),
                              primary: Color(0xFF00A0FF),
                              secondary: Color(0xFF1C2240),
                              tertiary: Color(0xFFFACC2C))),
                      localizationsDelegates: const [
                        //AppLocalizations.delegate,
                        GlobalMaterialLocalizations.delegate,
                        GlobalWidgetsLocalizations.delegate,
                        GlobalCupertinoLocalizations.delegate
                      ],
                      supportedLocales: const [
                        Locale('fr'), // French
                        Locale('en'), // English
                      ],
                      locale: Locale(value),
                      home: UpgradeAlert(child: const AppView())));
            }));
  }
}

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  late StreamSubscription<List<ConnectivityResult>> subscription;
  @override
  initState() {
    super.initState();

    subscription = sl<Connectivity>()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      print(result);
      // Received changes in available connectivity types!
    });
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        var token = await FirebaseMessaging.instance.getToken();
        print(token);
      },
    );
    //initPlatformState();
  }

// Be sure to cancel subscription after you are done
  @override
  dispose() {
    subscription.cancel();
    super.dispose();
  }

/* 
  Future<void> initPlatformState() async {
    if (!mounted) return;

    await InfobipMobilemessaging.init(mmconfiguration.Configuration(
      applicationCode:
          '2aeff1413ccc78eda6c339a68bcf8e5d-d3009980-ccfa-4974-9a98-e25bfe2eb3e7', //dotenv.get('INFOBIP_KEY'),
      inAppChatEnabled: true,
      fullFeaturedInAppsEnabled: false,
      defaultMessageStorage: true,
      iosSettings: mmconfiguration.IOSSettings(
          notificationTypes: ['alert', 'badge', 'sound'],
          forceCleanup: false,
          logging: true,
          withoutRegisteringForRemoteNotifications: false),
      webRTCUI: mmconfiguration.WebRTCUI(),
      //configurationId:
      // Comment out to apply In-app chat customization
      //inAppChatCustomization: chatCustomization.customTheme,
    ));
    InfobipMobilemessaging.setJwt(dotenv.get('INFOBIP_KEY'));
    // Comment out to automatically enable WebRTC
    // try {
    //   await InfobipMobilemessaging.enableChatCalls();
    //   print('Calls enabled.');
    // } catch (err) {
    //   print('Calls enable error: $err');
    // }
    InfobipMobilemessaging.setupiOSChatSettings(IOSChatSettings(
      title: 'Flutter Example Chat',
      sendButtonColor: '#ff5722',
      navigationBarItemsColor: '#8DFF33',
      navigationBarColor: '#c41c00',
      navigationBarTitleColor: '#000000',
    ));
  }
 */
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthenticateBloc, AuthenticateState>(
        builder: (context, state) {
      print(state);
      if (state is AuthenticateInitial) {
        Future.delayed(
            const Duration(milliseconds: 1500),
            () => context
                .read<AuthenticateBloc>()
                .add(const LoadAuthenticateEvent()));
        return const LauncherSplash();
      }
      if (state is UnAuthenticate || state is AuthenticateFailure) {
        return OnBoardUI();
      }

      if (state is Authenticated) {
        //InfobipMobilemessaging.enableCalls(state.user.phoneNumber!);
        // InfobipMobilemessaging.showChat();
        /*  WidgetsBinding.instance.addPostFrameCallback((_) {
          if (state.userDetails.mustChangePwd == true) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ResetPasswordPage(
                          onSuccess: () {
                            context
                                .read<AuthenticateBloc>()
                                .add(const LoadAuthenticatedUserInfoEvent());
                            Navigator.pop(context);
                          },
                        )));
          }
        });
        */
        return BlocProvider(
            create: (context) => sl<RideBloc>(), child: HomeUI());
      }
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    });
  }
}
