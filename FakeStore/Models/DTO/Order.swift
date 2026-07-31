//
//  Order.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Order: Decodable {
    let id: Int
    let status: String
    let totalAmount: Double

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case status, totalAmount
    }
}