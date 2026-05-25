package com.tuwei.subscreen.flutter_subscreen_plugin

abstract class Constant {
    companion object {
        const val METHOD_SUPPORT_DOUBLE_SCREEN = "supportDoubleScreen" //是否支持多屏
        const val METHOD_CHECK_OVERLAY_PERMISSION = "checkOverlayPermission" //校验overlay权限
        const val METHOD_REQUEST_OVERLAY_PERMISSION = "requestOverlayPermission" //请求overlay权限
        const val METHOD_DOUBLE_SCREEN_SHOW = "doubleScreenShow" //显示副屏
        const val METHOD_DOUBLE_SCREEN_CANCEL = "doubleScreenCancel" //关闭副屏
    }
}