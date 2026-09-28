import Flutter
import UIKit

let kChannel = "brand"
let kMethodFlavor = "getBrand"

@main
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
        
        let result = super.application(application, didFinishLaunchingWithOptions: launchOptions)

        if let controller = window?.rootViewController as? FlutterViewController {
            controller.view.backgroundColor = UIColor.white

            let flavorChannel = FlutterMethodChannel(
                name: kChannel,
                binaryMessenger: controller.binaryMessenger
            )
            
            flavorChannel.setMethodCallHandler { (call, result) in
                if call.method == kMethodFlavor {
                    if let flavor = Bundle.main.object(forInfoDictionaryKey: "Brand") as? String {
                        result(flavor)
                    } else {
                        result(
                            FlutterError(
                                code: "UNAVAILABLE",
                                message: "Brand not available",
                                details: nil
                            )
                        )
                    }
                }
            }
        }

        return result
    }
}
