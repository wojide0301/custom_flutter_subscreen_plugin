import 'dart:async';

import 'package:flutter/services.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_subscreen_plugin_method_channel.dart';

abstract class FlutterSubscreenPluginPlatform extends PlatformInterface {
  /// Constructs a FlutterSubscreenPluginPlatform.
  FlutterSubscreenPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSubscreenPluginPlatform _instance =
      MethodChannelFlutterSubscreenPlugin();

  /// The default instance of [FlutterSubscreenPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSubscreenPlugin].
  static FlutterSubscreenPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSubscreenPluginPlatform] when
  /// they register themselves.
  static set instance(FlutterSubscreenPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// 检查设备是否支持多屏
  Future<bool> get isMultipleScreen {
    throw UnimplementedError(
      'isMultipleScreen has not been implemented on $runtimeType',
    );
  }

  /// 检查悬浮窗权限
  Future<bool> get checkOverlayPermission {
    throw UnimplementedError(
      'checkOverlayPermission has not been implemented on $runtimeType',
    );
  }

  /// 请求悬浮窗权限
  Future<void> requestOverlayPermission() {
    throw UnimplementedError(
      'requestOverlayPermission has not been implemented on $runtimeType',
    );
  }

  /// 显示副屏
  Future<void> doubleScreenShow() {
    throw UnimplementedError(
      'doubleScreenShow has not been implemented on $runtimeType',
    );
  }

  /// 关闭副屏
  Future<void> doubleScreenCancel() {
    throw UnimplementedError(
      'doubleScreenCancel has not been implemented on $runtimeType',
    );
  }

  /// 向副屏发送消息
  /// [method] 方法名
  /// [params] 参数
  Future<void> sendMsgToViceScreen(
    String method, {
    Map<String, dynamic>? params,
  }) {
    throw UnimplementedError(
      'sendMsgToViceScreen has not been implemented on $runtimeType',
    );
  }

  /// 向主屏发送消息
  /// [method] 方法名
  /// [params] 参数
  Future<void> sendMsgToMainScreen(
    String method, {
    Map<String, dynamic>? params,
  }) {
    throw sendMsgToMainScreen(
      'sendMsgToViceScreen has not been implemented on $runtimeType',
    );
  }

  /// 获取副屏事件流
  Stream<MethodCall> get viceStream =>
      throw UnimplementedError('viceStream not found');

  /// 获取主屏事件流
  Stream<MethodCall> get mainStream =>
      throw UnimplementedError('mainStream not found');
}
