//
//  ItemTableViewCell.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit
import SnapKit

final class ItemTableViewCell: UITableViewCell {

    private let thumbnailImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 8
        iv.backgroundColor = .systemGray5
        return iv
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15, weight: .medium)
        label.numberOfLines = 2
        return label
    }()

    private var currentImageURL: String?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .default, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.addSubview(thumbnailImageView)
        contentView.addSubview(titleLabel)

        thumbnailImageView.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.size.equalTo(50)
            make.top.bottom.equalToSuperview().inset(8)
        }

        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(thumbnailImageView.snp.trailing).offset(12)
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        if let currentImageURL {
            ImageLoader.shared.cancel(for: currentImageURL)
        }
        thumbnailImageView.image = nil
        currentImageURL = nil
    }

    func configure(title: String, imageURLString: String?) {
        titleLabel.text = title

        guard let imageURLString else {
            thumbnailImageView.image = UIImage(systemName: "photo")
            return
        }

        currentImageURL = imageURLString
        ImageLoader.shared.loadImage(from: imageURLString) { [weak self] result in
            DispatchQueue.main.async {
                guard let self, self.currentImageURL == imageURLString else { return }
                if case .success(let image) = result {
                    self.thumbnailImageView.image = image
                }
            }
        }
    }
}
