//
//  Photo.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


struct Photo: Decodable {
    let id: Int
    let title: String
    let thumbnailUrl: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title, thumbnailUrl
    }
}