//
//  Wishlist.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Wishlist: Decodable {
    let id: Int
    let userId: Int
    let productIds: [Int]

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, productIds
    }
}