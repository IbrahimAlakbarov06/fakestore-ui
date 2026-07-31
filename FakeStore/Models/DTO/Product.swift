//
//  Product.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Product: Decodable {
    let id: Int
    let title: String
    let price: Double
    let description: String?
    let category: String?
    let image: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title, price, description, category, image
    }
}
