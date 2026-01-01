//
//  User.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import Foundation

struct User : Codable {
    let id : String
    let email: String
    let name: String
    let joined : TimeInterval
}
