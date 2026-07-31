//
//  Review.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Review: Decodable {
    let id: Int
    let rating: Int
    let comment: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case rating, comment
    }
}