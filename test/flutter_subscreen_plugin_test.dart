import 'package:flutter/services.dart';
import 'package:flutter_subscreen_plugin/flutter_subscreen_plugin_method_channel.dart';
import 'package:flutter_subscreen_plugin/flutter_subscreen_plugin_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSubscreenPluginPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSubscreenPluginPlatform {
  @override
  Future<bool> get checkOverlayPermission => throw UnimplementedError();

  @override
  Future<void> doubleScreenCancel() {
    throw UnimplementedError();
  }

  @override
  Future<void> doubleScreenShow() {
    throw UnimplementedError();
  }

  @override
  Future<bool> get isMultipleScreen => throw UnimplementedError();

  @override
  Stream<MethodCall> get mainStream => throw UnimplementedError();

  @override
  Future<void> requestOverlayPermission() {
    throw UnimplementedError();
  }

  @override
  Future<void> sendMsgToMainScreen(
    String method, {
    Map<String, dynamic>? params,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> sendMsgToViceScreen(
    String method, {
    Map<String, dynamic>? params,
  }) {
    throw UnimplementedError();
  }

  @override
  Stream<MethodCall> get viceStream => throw UnimplementedError();
}

void main() {
  final FlutterSubscreenPluginPlatform initialPlatform =
      FlutterSubscreenPluginPlatform.instance;

  test('$MethodChannelFlutterSubscreenPlugin is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterSubscreenPlugin>(),
    );
  });
}
