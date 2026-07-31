//
//  APIResponse.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct APIResponse<T: Decodable>: Decodable {
    let data: [T]
}