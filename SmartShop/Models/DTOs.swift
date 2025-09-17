//
//  DTOs.swift
//  SmartShop
//
//  Created by Thiago Serrão Braule Pinto on 9/16/25.
//

import Foundation

struct ErrorResponse: Codable{
    let message:String?
}

struct RegisterResponse: Codable{
    let message: String?
    let success: Bool
}

struct LoginResponse: Codable{
    let message: String?
    let token: String?
    let userId: Int?
    let success: Bool
}

