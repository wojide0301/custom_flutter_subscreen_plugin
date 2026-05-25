// 导入必要的Dart和Flutter库
import 'dart:async';

import 'package:flutter/services.dart';

// 导入平台接口定义
import 'constant.dart';
import 'flutter_subscreen_plugin_platform_interface.dart';

/// 实现副屏功能的MethodChannel插件类
class MethodChannelFlutterSubscreenPlugin
    extends FlutterSubscreenPluginPlatform {
  // 主屏的MethodChannel，用于与原生平台通信
  late final MethodChannel mainScreenChannel = const MethodChannel(
    'flutter_subscreen_main_channel',
  )..setMethodCallHandler(_onMainChannelMethodHandler);

  // 副屏的MethodChannel，用于与原生平台通信
  MethodChannel? subScreenChannel;

  // 副屏事件流控制器，用于广播副屏事件
  StreamController<MethodCall>? subStreamController;

  // 主屏事件流控制器，用于广播主屏事件
  StreamController<MethodCall>? mainStreamController;

  /// 处理副屏通道的方法调用
  ///
  /// 当副屏通道接收到方法调用时，将调用事件添加到流中供外部监听
  Future<dynamic> _onSubChannelMethodHandler(MethodCall call) async {
    // 将接收到的副屏事件添加到流中，供外部监听
    subStreamController?.sink.add(call);
  }

  /// 处理主屏通道的方法调用
  ///
  /// 当主屏通道接收到方法调用时，将调用事件添加到流中供外部监听
  Future<dynamic> _onMainChannelMethodHandler(MethodCall call) async {
    // 将接收到的主屏事件添加到流中，供外部监听
    mainStreamController?.sink.add(call);
  }

  /// 获取副屏事件流
  ///
  /// 返回一个广播流，用于监听副屏事件
  @override
  Stream<MethodCall> get viceStream {
    subScreenChannel ??= MethodChannel("flutter_subscreen_sub_channel")
      ..setMethodCallHandler(_onSubChannelMethodHandler);
    // 如果流控制器未初始化，则创建一个广播流控制器
    subStreamController ??= StreamController<MethodCall>.broadcast();
    return subStreamController!.stream;
  }

  /// 获取主屏事件流
  ///
  /// 返回一个广播流，用于监听主屏事件
  @override
  Stream<MethodCall> get mainStream {
    // 如果流控制器未初始化，则创建一个广播流控制器
    mainStreamController ??= StreamController<MethodCall>.broadcast();
    return mainStreamController!.stream;
  }

  ///返回支付支持双屏
  @override
  Future<bool> get isMultipleScreen async {
    return await mainScreenChannel.invokeMethod<bool>(
          Constants.supportDoubleScreen,
        ) ??
        false;
  }

  ///校验overlay窗口权限
  @override
  Future<bool> get checkOverlayPermission async {
    return await mainScreenChannel.invokeMethod<bool>(
          Constants.checkOverlayPermission,
        ) ??
        false;
  }

  ///请求overlay窗口权限
  @override
  Future<void> requestOverlayPermission() {
    return mainScreenChannel.invokeMethod(Constants.requestOverlayPermission);
  }

  ///打开副屏
  @override
  Future<void> doubleScreenShow() {
    return mainScreenChannel.invokeMethod(Constants.doubleScreenShow);
  }

  ///关闭副屏
  @override
  Future<void> doubleScreenCancel() {
    return mainScreenChannel.invokeMethod(Constants.doubleScreenCancel);
  }

  ///给主屏幕调用，发送事件体给副屏
  @override
  Future<void> sendMsgToViceScreen(
    String method, {
    Map<String, dynamic>? params,
  }) async {
    return await mainScreenChannel.invokeMethod(method, params ?? {});
  }

  ///给副屏幕调用，发送事件体给主屏
  @override
  Future<void> sendMsgToMainScreen(
    String method, {
    Map<String, dynamic>? params,
  }) async {
    return await subScreenChannel?.invokeMethod(method, params ?? {});
  }
}
