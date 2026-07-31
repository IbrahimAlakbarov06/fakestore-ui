//
//  Category.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Category: Decodable {
    let id: Int
    let name: String
    let description: String?
    let parentId: Int?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, description, parentId
    }
}
