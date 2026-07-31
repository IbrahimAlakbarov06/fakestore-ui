//
//  URLSessionClosureNetworkService.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//

import Foundation

final class URLSessionClosureNetworkService: NetworkServiceProtocol {
    func fetch<T: Decodable>(url: String) async throws -> APIResponse<T> {
        guard let requestURL = URL(string: url) else { throw URLError(.badURL) }
        return try await withCheckedThrowingContinuation { continuation in
            URLSession.shared.request(with: .init(url: requestURL)) { (result: Result<APIResponse<T>, Error>) in
                continuation.resume(with: result)
            }
        }
    }
}
