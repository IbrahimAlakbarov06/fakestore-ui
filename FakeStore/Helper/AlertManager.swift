//
//  AlertManager.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit

enum AlertManager {
    static func showError(on viewController: UIViewController, message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        viewController.present(alert, animated: true)
    }
}