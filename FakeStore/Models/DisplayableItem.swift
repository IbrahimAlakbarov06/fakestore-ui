//
//  DisplayableItem.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


protocol DisplayableItem {
    var displayTitle: String { get }
}

extension User: DisplayableItem {
    var displayTitle: String { "\(name) — \(role)" }
}
extension Wishlist: DisplayableItem {
    var displayTitle: String { "User \(userId) — \(productIds.count) items" }
}
extension Review: DisplayableItem {
    var displayTitle: String { "★\(rating) — \(comment)" }
}
extension Order: DisplayableItem {
    var displayTitle: String { "\(status) — $\(totalAmount)" }
}
extension Payment: DisplayableItem {
    var displayTitle: String { "\(method) — \(status)" }
}
extension Coupon: DisplayableItem {
    var displayTitle: String { "\(code) — \(status)" }
}
extension Post: DisplayableItem {
    var displayTitle: String { title }
}
extension Comment: DisplayableItem {
    var displayTitle: String { "\(name): \(body)" }
}
extension Todo: DisplayableItem {
    var displayTitle: String { "\(title) — \(status)" }
}
extension AppNotification: DisplayableItem {
    var displayTitle: String { "\(type): \(message)" }
}
