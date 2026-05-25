import 'package:flutter/services.dart';

import 'flutter_subscreen_plugin_platform_interface.dart';

/// Flutter 副屏插件
///
/// 提供副屏显示、消息传递等功能
class FlutterSubscreenPlugin {
  /// 检查设备是否支持多屏
  ///
  /// 返回 [Future<bool>] 表示设备是否支持多屏显示
  static Future<bool> get isMultipleScreen async {
    return FlutterSubscreenPluginPlatform.instance.isMultipleScreen;
  }

  /// 检查悬浮窗权限
  ///
  /// 返回 [Future<bool>] 表示是否有悬浮窗权限
  static Future<bool> get checkOverlayPermission async {
    return FlutterSubscreenPluginPlatform.instance.checkOverlayPermission;
  }

  /// 请求悬浮窗权限
  ///
  /// 调用系统API请求悬浮窗权限
  static Future<void> requestOverlayPermission() async {
    return FlutterSubscreenPluginPlatform.instance.requestOverlayPermission();
  }

  /// 显示副屏
  ///
  /// 如果设备支持多屏，则显示副屏
  static Future<void> doubleScreenShow() async {
    return FlutterSubscreenPluginPlatform.instance.doubleScreenShow();
  }

  /// 关闭副屏
  ///
  /// 关闭当前显示的副屏
  static Future<void> doubleScreenCancel() async {
    return FlutterSubscreenPluginPlatform.instance.doubleScreenCancel();
  }

  /// 向副屏发送消息
  ///
  /// [method] 方法名
  /// [params] 可选参数
  ///
  /// 返回 [Future<void>] 表示消息发送是否成功
  static Future<void> sendMsgToViceScreen(
    String method, {
    Map<String, dynamic>? params,
  }) async {
    return FlutterSubscreenPluginPlatform.instance.sendMsgToViceScreen(
      method,
      params: params,
    );
  }

  /// 向主屏发送消息
  ///
  /// [method] 方法名
  /// [params] 可选参数
  ///
  /// 返回 [Future<void>] 表示消息发送是否成功
  static Future<void> sendMsgToMainScreen(
    String method, {
    Map<String, dynamic>? params,
  }) {
    return FlutterSubscreenPluginPlatform.instance.sendMsgToMainScreen(
      method,
      params: params,
    );
  }

  /// 获取副屏事件流
  ///
  /// 用于监听副屏发送的消息和事件
  static Stream<MethodCall> get viceStream =>
      FlutterSubscreenPluginPlatform.instance.viceStream;

  /// 获取主屏事件流
  ///
  /// 用于监听主屏发送的消息和事件
  static Stream<MethodCall> get mainStream =>
      FlutterSubscreenPluginPlatform.instance.mainStream;
}
