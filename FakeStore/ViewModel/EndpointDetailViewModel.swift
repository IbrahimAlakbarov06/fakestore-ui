//
//  EndpointDetailViewModel.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import Foundation

final class EndpointDetailViewModel<T: Decodable> {

    private let networkService: NetworkServiceProtocol
    let endpoint: APIEndpoint

    var reload: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?

    var items: [T] = [] {
        didSet { reload?() }
    }

    init(endpoint: APIEndpoint, networkService: NetworkServiceProtocol = AlamofireNetworkService()) {
        self.endpoint = endpoint
        self.networkService = networkService
    }

    func fetchData() async {
        onLoadingChanged?(true)
        do {
            let response: APIResponse<T> = try await networkService.fetch(url: endpoint.fullURL)
            self.items = response.data
            onLoadingChanged?(false)
        } catch {
            onLoadingChanged?(false)
            onError?("Failed to load \(endpoint.title)")
        }
    }
}
