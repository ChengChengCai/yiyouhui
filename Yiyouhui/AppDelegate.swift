//
//  AppDelegate.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    // 1. 恢复 window 属性
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        // 2. 创建主窗口
        window = UIWindow(frame: UIScreen.main.bounds)
        
        // 3. 设置根视图控制器
        let mtVC = BaseMainTabController()
        window?.rootViewController = mtVC
        
        // 4. 显示窗口
        window?.makeKeyAndVisible()
        return true
    }


}

