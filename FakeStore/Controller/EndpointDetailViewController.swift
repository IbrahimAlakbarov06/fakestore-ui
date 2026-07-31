import UIKit
import SnapKit

final class EndpointDetailViewController<T: Decodable>: UIViewController, UITableViewDataSource {

    private let viewModel: EndpointDetailViewModel<T>

    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.dataSource = self
        tv.register(ItemTableViewCell.self, forCellReuseIdentifier: ItemTableViewCell.identifier)
        tv.register(TextItemTableViewCell.self, forCellReuseIdentifier: TextItemTableViewCell.identifier)
        return tv
    }()
    
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    init(viewModel: EndpointDetailViewModel<T>) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = viewModel.endpoint.title
        view.backgroundColor = .white
        setupUI()
        bindViewModel()

        Task {
            await viewModel.fetchData()
        }
    }

    private func setupUI() {
        view.addSubview(tableView)
        view.addSubview(activityIndicator)

        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }

        activityIndicator.center = view.center
        activityIndicator.hidesWhenStopped = true
    }

    private func bindViewModel() {
        viewModel.reload = { [weak self] in
            DispatchQueue.main.async {
                self?.tableView.reloadData()
            }
        }

        viewModel.onLoadingChanged = { [weak self] isLoading in
            DispatchQueue.main.async {
                if isLoading {
                    self?.activityIndicator.startAnimating()
                } else {
                    self?.activityIndicator.stopAnimating()
                }
            }
        }

        viewModel.onError = { [weak self] message in
            DispatchQueue.main.async {
                guard let self else { return }
                AlertManager.showError(on: self, message: message)
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = viewModel.items[indexPath.row]

        if let product = item as? Product {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: ItemTableViewCell.identifier, for: indexPath) as? ItemTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(title: product.title, imageURLString: product.image)
            return cell
        }

        if let amazonProduct = item as? AmazonProduct {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: ItemTableViewCell.identifier, for: indexPath) as? ItemTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(title: amazonProduct.title, imageURLString: amazonProduct.image)
            return cell
        }

        if let category = item as? Category {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: ItemTableViewCell.identifier, for: indexPath) as? ItemTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(title: category.name, imageURLString: nil)
            return cell
        }

        if let photo = item as? Photo {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: ItemTableViewCell.identifier, for: indexPath) as? ItemTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(title: photo.title, imageURLString: photo.thumbnailUrl)
            return cell
        }

        if let displayable = item as? DisplayableItem {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: TextItemTableViewCell.identifier, for: indexPath) as? TextItemTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(title: displayable.displayTitle)
            return cell
        }

        return UITableViewCell()
    }
}
