//
//  Payment.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Payment: Decodable {
    let id: Int
    let amount: Double
    let method: String
    let status: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case amount, method, status
    }
}