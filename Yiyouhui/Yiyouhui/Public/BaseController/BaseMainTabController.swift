//
//  BaseMainTabController.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

class CustomTabBar: UITabBar {

    private let centerButton = UIButton()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCenterButton()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupCenterButton()
    }

    private func setupCenterButton() {
        centerButton.setImage(UIImage.icon1, for: .normal)
        centerButton.tintColor = .systemBlue
        centerButton.addTarget(self, action: #selector(centerButtonTapped), for: .touchUpInside)
        addSubview(centerButton)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let tabBarHeight = bounds.height
        let buttonSize: CGFloat = 60
        let centerX = bounds.width / 2
        let centerY = tabBarHeight / 2 - buttonSize / 2 - 50

        centerButton.frame = CGRect(x: centerX - buttonSize / 2, y: centerY, width: buttonSize, height: buttonSize)
        centerButton.layer.cornerRadius = buttonSize / 2
        bringSubviewToFront(centerButton)
    }

    @objc private func centerButtonTapped() {
        // 触发中间按钮点击事件
        NotificationCenter.default.post(name: Notification.Name("CenterButtonTapped"), object: nil)
    }

    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        let newPoint = convert(point, to: centerButton)
        if centerButton.point(inside: newPoint, with: event) {
            return centerButton
        }
        return super.hitTest(point, with: event)
    }
}

class BaseMainTabController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // 使用自定义 TabBar
        let customTabBar = CustomTabBar()
        setValue(customTabBar, forKey: "tabBar")

        setupViewControllers()

        NotificationCenter.default.addObserver(self, selector: #selector(centerAction), name: Notification.Name("CenterButtonTapped"), object: nil)
    }

    private func setupViewControllers() {
        let vc1 = generateNavController(vc: HomePage(), title: "首页", image: "house")
        let vc2 = generateNavController(vc: ChooseBuy(), title: "选购", image: "magnifyingglass")
        let empty = LiveBroadcast() // 占位，不显示
        let vc4 = generateNavController(vc: FriendCircle(), title: "益友圈", image: "bubble.left")
        let vc5 = generateNavController(vc: MyAccount(), title: "我的", image: "person")

        viewControllers = [vc1, vc2, empty, vc4, vc5]
    }

    private func generateNavController(vc: UIViewController, title: String, image: String) -> UINavigationController {
        let nav = UINavigationController(rootViewController: vc)
        nav.tabBarItem.title = title
        nav.tabBarItem.image = UIImage(systemName: image)
        return nav
    }

    @objc private func centerAction() {
        // 点击中间按钮的逻辑
//        let vc = LiveBroadcast()
//        vc.modalPresentationStyle = .fullScreen
//        present(vc, animated: true, completion: nil)
        
        // 点击中间按钮的逻辑：切换到中间的空控制器
        self.selectedIndex = 2
    }
}
