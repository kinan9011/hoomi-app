import Flutter
import UIKit
import workmanager_apple

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // BGTaskScheduler handlers must be registered before launch finishes.
    // Identifiers MUST match BGTaskSchedulerPermittedIdentifiers in Info.plist
    // and kBackgroundNotifyTask / kBackgroundSyncPullTask in
    // lib/background/background_tasks.dart.
    WorkmanagerPlugin.registerPeriodicTask(
      withIdentifier: "hoomi.background.notify",
      frequency: NSNumber(value: 24 * 60 * 60)
    )
    WorkmanagerPlugin.registerPeriodicTask(
      withIdentifier: "hoomi.background.sync_pull",
      frequency: NSNumber(value: 15 * 60)
    )
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
