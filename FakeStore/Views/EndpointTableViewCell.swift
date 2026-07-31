//
//  EndpointTableViewCell.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit

final class EndpointTableViewCell: UITableViewCell {

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .default, reuseIdentifier: reuseIdentifier)
        accessoryType = .disclosureIndicator
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with endpoint: APIEndpoint) {
        textLabel?.text = endpoint.title
    }
}

extension UITableViewCell {
    static var identifier: String {
        String(describing: self)
    }
}
