//
//  Adaptation.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

struct DeviceAdaptation {

    // MARK: - 屏幕尺寸
    static var screenWidth: CGFloat {
        return UIScreen.main.bounds.width
    }

    static var screenHeight: CGFloat {
        return UIScreen.main.bounds.height
    }

    static var scale: CGFloat {
        return UIScreen.main.scale
    }

    // MARK: - Window & RootView
    static var keyWindow: UIWindow? {
        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first?.windows.first { $0.isKeyWindow }
    }

    static var rootView: UIView? {
        return keyWindow?.rootViewController?.view
    }

    // MARK: - 状态栏高度
    static var statusBarHeight: CGFloat {
        if let window = keyWindow {
            return window.windowScene?.statusBarManager?.statusBarFrame.height ?? 0
        }
        return 0
    }

    static let navBarHeight: CGFloat = 44.0

    // MARK: - 顶部总高度
    static var topHeight: CGFloat {
        return statusBarHeight + navBarHeight
    }

    // MARK: - 底部安全距离
    static var bottomSafeArea: CGFloat {
        return keyWindow?.safeAreaInsets.bottom ?? 0
    }

    // MARK: - TabBar 高度
    static var tabBarHeight: CGFloat {
        return bottomSafeArea > 0 ? 83 : 49
    }

    static var tabBarHeightForPad: CGFloat {
        return isFullScreenPad ? 65 : 50
    }

    // MARK: - 设备判断
    static var isPhone: Bool {
        return UIDevice.current.userInterfaceIdiom == .phone
    }

    static var isPad: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }

    static var isIPhoneXSeries: Bool {
        guard let window = keyWindow else { return false }
        return window.safeAreaInsets.bottom > 0
    }

    static var isFullScreenPad: Bool {
        guard isPad, let window = keyWindow else { return false }
        return window.safeAreaInsets.bottom > 0
    }
}


/*
 手机型号            开发尺寸            设计分辨率           倍率
  4/4S             320*480pt         640*960px           @2x
 5/5S/5c/se        320*568pt         640*1136px          @2x
 6/6S/7/8          375*667pt         750*1334px          @2x
 6/6S/7/8 plus     414*736pt         1242*2208px         @3x
 
 X                 375*812pt         1125*2436px         @3x
 XS                375*812pt         1125*2436px         @3x
 XS Max            414*896pt         1242*2688px         @3x
 XR                414*896pt         828*1792px          @2x
 11                414*896pt         828*1792px          @2x
 11 Pro            375*812pt         1125*2436px         @3x
 11 Pro Max        414*896pt         1242*2688px         @3x
 12 mini           360*780pt         1080*2340px         @3x
 12 pro max        428*926pt         1284*2778px         @3x
 12 pro            390*844pt         1170*2532px         @3x
 12                390*844pt         1170*2532px         @3x
 
 
 ipad9.7           768*1024          1536*2048           @2x
 ipad12.9          1024*1336         2048*2732           @2x
 ipad10.5          834*1112                              @2x
 ipad11            834*1194                              @2x
 */
