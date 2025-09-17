//
//  Constants.swift
//  SmartShop
//
//  Created by Mohammad Azam on 9/19/24.
//

import Foundation

struct Constants {
    
    struct Urls {
        static let register: URL = URL(string: "http://localhost:3000/api/auth/register")!
        static let login: URL = URL(string: "http://localhost:3000/api/auth/login")!
        static let products: URL = URL(string: "http://localhost:3000/api/products")!
        static let createProduct: URL = URL(string: "http://localhost:3000/api/products")!
        static let uploadProductImage = URL(string: "http://localhost:3000/api/products/upload")!
        static let addCartItem = URL(string: "http://localhost:3000/api/cart/items")!
        static let loadCart = URL(string: "http://localhost:3000/api/cart")!
        static let updateUserInfo = URL(string: "http://localhost:3000/api/user")!
        static let loadUserInfo = URL(string: "http://localhost:3000/api/user")!
        static let createPaymentIntent = URL(string: "http://localhost:3000/api/payment/create-payment-intent")!
        static let createOrder = URL(string: "http://localhost:3000/api/orders/create-order")! 
        
        static func deleteCartItem(_ cartItemId: Int) -> URL {
            URL(string: "http://localhost:3000/api/cart/item/\(cartItemId)")!
        }
        
        static func myProducts(_ userId: Int) -> URL {
            URL(string: "http://localhost:3000/api/products/user/\(userId)")!
        }
        
        static func deleteProduct(_ productId: Int) -> URL {
            URL(string: "http://localhost:3000/api/products/\(productId)")!
        }
        
        static func updateProduct(_ productId: Int) -> URL {
            URL(string: "http://localhost:3000/api/products/\(productId)")!
        }
        
    }
    
}
