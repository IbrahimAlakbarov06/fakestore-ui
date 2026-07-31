//
//  Coupon.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Coupon: Decodable {
    let id: Int
    let code: String
    let discountValue: Double
    let status: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case code, discountValue, status
    }
}