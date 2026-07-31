//
//  URLSessionAsyncNetworkService.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//

import Foundation

final class URLSessionAsyncNetworkService: NetworkServiceProtocol {
    func fetch<T: Decodable>(url: String) async throws -> APIResponse<T> {
        guard let requestURL = URL(string: url) else { throw URLError(.badURL) }
        return try await URLSession.shared.requestWithAsyncAwait(with: .init(url: requestURL))
    }
}
