//
//  AmazonProduct.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct AmazonProduct: Decodable {
    let id: Int
    let title: String
    let price: Double
    let description: String?
    let category: String?
    let image: String?
    let rating: Rating?

    struct Rating: Decodable {
        let rate: Double?
        let count: Int?
    }
}