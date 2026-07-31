//
//  User.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct User: Decodable {
    let id: Int
    let name: String
    let email: String
    let role: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, email, role
    }
}
