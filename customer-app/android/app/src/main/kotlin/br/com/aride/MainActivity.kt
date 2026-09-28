package br.com.aride

import br.com.aride.BuildConfig.FLAVOR
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

private const val kChannel = "brand"
private const val kMethodFlavor = "getBrand"

class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, kChannel)
            .setMethodCallHandler { call, result ->
                if (call.method == kMethodFlavor) {
                    result.success(FLAVOR)
                } else {
                    result.notImplemented()
                }
            }
    }
}
