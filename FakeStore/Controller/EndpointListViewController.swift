//
//  EndpointListViewController.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit
import SnapKit

final class EndpointListViewController: UIViewController {

    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.dataSource = self
        tv.delegate = self
        tv.register(EndpointTableViewCell.self, forCellReuseIdentifier: EndpointTableViewCell.identifier)
        return tv
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Fake Store API"
        view.backgroundColor = .white
        setupUI()
    }

    private func setupUI() {
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
}

extension EndpointListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        APIEndpoint.allCases.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: EndpointTableViewCell.identifier, for: indexPath) as? EndpointTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: APIEndpoint.allCases[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let endpoint = APIEndpoint.allCases[indexPath.row]
        let detailVC = makeDetailViewController(for: endpoint)
        navigationController?.pushViewController(detailVC, animated: true)
    }

    private func makeDetailViewController(for endpoint: APIEndpoint) -> UIViewController {
        switch endpoint {

        case .products, .walmartProducts:
            let vm = EndpointDetailViewModel<Product>(endpoint: endpoint, networkService: AlamofireNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .amazonProducts:
            let vm = EndpointDetailViewModel<AmazonProduct>(endpoint: endpoint, networkService: AlamofireClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .categories:
            let vm = EndpointDetailViewModel<Category>(endpoint: endpoint, networkService: URLSessionAsyncNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .users:
            let vm = EndpointDetailViewModel<User>(endpoint: endpoint, networkService: URLSessionClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .wishlists:
            let vm = EndpointDetailViewModel<Wishlist>(endpoint: endpoint, networkService: URLSessionClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .reviews:
            let vm = EndpointDetailViewModel<Review>(endpoint: endpoint, networkService: URLSessionClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .orders:
            let vm = EndpointDetailViewModel<Order>(endpoint: endpoint, networkService: AlamofireNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .payments:
            let vm = EndpointDetailViewModel<Payment>(endpoint: endpoint, networkService: AlamofireNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .coupons:
            let vm = EndpointDetailViewModel<Coupon>(endpoint: endpoint, networkService: AlamofireClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .posts:
            let vm = EndpointDetailViewModel<Post>(endpoint: endpoint, networkService: AlamofireClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .comments:
            let vm = EndpointDetailViewModel<Comment>(endpoint: endpoint, networkService: AlamofireClosureNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .photos:
            let vm = EndpointDetailViewModel<Photo>(endpoint: endpoint, networkService: URLSessionAsyncNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .todos:
            let vm = EndpointDetailViewModel<Todo>(endpoint: endpoint, networkService: URLSessionAsyncNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .notifications:
            let vm = EndpointDetailViewModel<AppNotification>(endpoint: endpoint, networkService: URLSessionAsyncNetworkService())
            return EndpointDetailViewController(viewModel: vm)

        case .carts:
            let vc = UIViewController()
            vc.view.backgroundColor = .white
            vc.title = endpoint.title
            return vc
        }
    }
}
