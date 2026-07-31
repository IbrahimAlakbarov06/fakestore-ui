//
//  AlamofireClosureService.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import Alamofire

final class AlamofireClosureService {
    func fetch<T: Decodable>(url: String, completion: @escaping (Result<APIResponse<T>, Error>) -> Void) {
        AF.request(url)
            .validate()
            .responseDecodable(of: APIResponse<T>.self) { response in
                switch response.result {
                case .success(let value):
                    completion(.success(value))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}