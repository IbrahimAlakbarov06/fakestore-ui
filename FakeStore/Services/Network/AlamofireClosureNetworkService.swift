//
//  AlamofireClosureNetworkService.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


final class AlamofireClosureNetworkService: NetworkServiceProtocol {
    private let closureService = AlamofireClosureService() 

    func fetch<T: Decodable>(url: String) async throws -> APIResponse<T> {
        try await withCheckedThrowingContinuation { continuation in
            closureService.fetch(url: url) { (result: Result<APIResponse<T>, Error>) in
                continuation.resume(with: result)
            }
        }
    }
}
