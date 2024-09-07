import UIKit
import Flutter
import GoogleMaps
import FirebaseCore
//import MobileMessaging

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
   GMSServices.provideAPIKey("AIzaSyCZ13CW6d7qMEUnhTvI4xurtshpAwgjWeY")
    //MobileMessagingPluginApplicationDelegate.install()
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
