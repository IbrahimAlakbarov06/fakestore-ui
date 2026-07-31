//
//  NetworkManager.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit

protocol NetworkManager {
    func request<T: Decodable>(with request: URLRequest, completion: @escaping (Result<T, Error>) -> Void)
    func requestWithAsyncAwait<T: Decodable>(with request: URLRequest) async throws -> T
}

extension URLSession: NetworkManager {

    func request<T: Decodable>(with request: URLRequest, completion: @escaping (Result<T, Error>) -> Void) {
        dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            do {
                let decodedData = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedData))
            } catch {
                completion(.failure(URLError(.cannotParseResponse)))
            }
        }.resume()
    }

    func requestWithAsyncAwait<T: Decodable>(with request: URLRequest) async throws -> T {
        let (data, _) = try await data(for: request)
        return try JSONDecoder().decode(T.self, from: data)
    }
}