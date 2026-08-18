//
//  ValidationRule.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 08/08/26.
//

import Foundation

enum ValidationRule {
    case required(message: String)
    case minLength(Int, message: String)
    case requiredLength(Int, message: String)
    case custom((String) -> Bool, message: String)

    func validate(_ value: String) -> String? {
        switch self {
        case .required(let message):
            return value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? message : nil

        case .minLength(let length, let message):
            return value.count >= length ? nil : message
        
        case .requiredLength(let length, let message):
            return value.count == length ? nil : message

        case .custom(let validator, let message):
            return validator(value) ? nil : message
        }
    }
}
