//
//  AppNotification.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct AppNotification: Decodable {
    let id: Int
    let message: String
    let type: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case message, type
    }
}