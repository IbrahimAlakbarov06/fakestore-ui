//
//  SceneDelegate.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        self.window = UIWindow(windowScene: windowScene)
        let listVC = EndpointListViewController()
        let navVC = UINavigationController(rootViewController: listVC)
        self.window?.rootViewController = navVC
        self.window?.makeKeyAndVisible()
    }


}

