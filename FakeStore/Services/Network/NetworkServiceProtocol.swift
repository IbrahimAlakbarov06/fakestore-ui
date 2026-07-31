//
//  NetworkServiceProtocol.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


protocol NetworkServiceProtocol {
    func fetch<T: Decodable>(url: String) async throws -> APIResponse<T>
}