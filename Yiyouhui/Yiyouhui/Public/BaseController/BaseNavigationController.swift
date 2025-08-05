//
//  BaseNavigationController.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

class BaseNavigationController: UINavigationController {

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationBar.isTranslucent = false
        navigationBar.barTintColor = AppColors.background
        navigationBar.tintColor = AppColors.black222222
        navigationBar.titleTextAttributes = [
            NSAttributedString.Key.foregroundColor: AppColors.black222222
        ]

        view.backgroundColor = AppColors.background

        navigationBar.setBackgroundImage(UIImage(), for: .any, barMetrics: .default)
        navigationBar.shadowImage = UIImage()

        if #available(iOS 15.0, *) {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = AppColors.background
            appearance.backgroundImage = UIImage.imageWithColor(AppColors.background)
            appearance.shadowImage = UIImage.imageWithColor(AppColors.background)
            appearance.shadowColor = nil
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // navigationBar.isHidden = false
    }

    override func pushViewController(_ viewController: UIViewController, animated: Bool) {
        if viewControllers.count > 0 {
            let backButton = UIButton(type: .custom)
            backButton.setImage(UIImage(named: "back 1"), for: .normal)
            backButton.addTarget(self, action: #selector(goBackAction), for: .touchUpInside)
            viewController.navigationItem.leftBarButtonItem = UIBarButtonItem(customView: backButton)
        }

        super.pushViewController(viewController, animated: animated)
    }

    @objc func goBackAction() {
        view.endEditing(true)
        popViewController(animated: true)
    }
}

extension UIImage {
    static func imageWithColor(_ color: UIColor) -> UIImage {
        let rect = CGRect(x: 0, y: 0, width: 1, height: 1)
        UIGraphicsBeginImageContext(rect.size)
        guard let context = UIGraphicsGetCurrentContext() else { return UIImage() }
        context.setFillColor(color.cgColor)
        context.fill(rect)
        let image = UIGraphicsGetImageFromCurrentImageContext() ?? UIImage()
        UIGraphicsEndImageContext()
        return image
    }
}
