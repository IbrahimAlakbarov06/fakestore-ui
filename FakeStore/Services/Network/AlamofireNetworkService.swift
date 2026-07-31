//
//  AlamofireNetworkService.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import Alamofire

final class AlamofireNetworkService: NetworkServiceProtocol {
    func fetch<T: Decodable>(url: String) async throws -> APIResponse<T> {
        try await AF.request(url)
            .validate()
            .serializingDecodable(APIResponse<T>.self)
            .value
    }
}