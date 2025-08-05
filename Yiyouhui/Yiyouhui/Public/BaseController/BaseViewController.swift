//
//  BaseViewController.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

class BaseViewController: UIViewController {

    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        // Custom initialization
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = AppColors.background
        self.edgesForExtendedLayout = []
    }

    func setUI() {
    }

    func setNav() {
    }

    func makeNoti() {
    }

    // MARK: - Network

    func loadData() {
    }
}
