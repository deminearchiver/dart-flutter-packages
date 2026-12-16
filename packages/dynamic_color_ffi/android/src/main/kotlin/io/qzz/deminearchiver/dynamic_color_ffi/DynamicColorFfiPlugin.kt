package io.qzz.deminearchiver.dynamic_color_ffi

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** DynamicColorFfiPlugin */
class DynamicColorFfiPlugin :
    FlutterPlugin,
    DynamicColorFfiPluginApi {
    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        DynamicColorFfiPluginApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun getPlatformVersion(): String = "Android ${android.os.Build.VERSION.RELEASE}"

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        DynamicColorFfiPluginApi.setUp(binding.binaryMessenger, null)
    }
}
