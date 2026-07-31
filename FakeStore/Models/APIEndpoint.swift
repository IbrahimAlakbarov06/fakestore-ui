//
//  APIEndpoint.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import Foundation

enum APIEndpoint: Int, CaseIterable {
    case users, wishlists, products, categories, reviews
    case amazonProducts, walmartProducts, orders, carts, payments
    case coupons, posts, comments, photos, todos, notifications

    var title: String {
        switch self {
        case .users: return "Users"
        case .wishlists: return "Wishlists"
        case .products: return "Products"
        case .categories: return "Categories"
        case .reviews: return "Reviews"
        case .amazonProducts: return "Amazon Products"
        case .walmartProducts: return "Walmart Products"
        case .orders: return "Orders"
        case .carts: return "Carts"
        case .payments: return "Payments"
        case .coupons: return "Coupons"
        case .posts: return "Posts"
        case .comments: return "Comments"
        case .photos: return "Photos"
        case .todos: return "Todos"
        case .notifications: return "Notifications"
        }
    }

    var path: String {
        switch self {
        case .users: return "/users"
        case .wishlists: return "/wishlists"
        case .products: return "/products"
        case .categories: return "/categories"
        case .reviews: return "/reviews"
        case .amazonProducts: return "/amazonproducts"
        case .walmartProducts: return "/walmartproducts"
        case .orders: return "/orders"
        case .carts: return "/carts"
        case .payments: return "/payments"
        case .coupons: return "/coupons"
        case .posts: return "/posts"
        case .comments: return "/comments"
        case .photos: return "/photos"
        case .todos: return "/todos"
        case .notifications: return "/notifications"
        }
    }

    var fullURL: String {
        "https://fakestoreapi.noksha.dev/api" + path
    }
}