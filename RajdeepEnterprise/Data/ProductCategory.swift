//
//  ProductCategory.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 25/07/26.
//

enum ProductCategory {
    case oil
    case barrel
    case earthClay
    case grease
    
    var name: String {
        switch self {
        case .oil:
            return "Oil"
        case .barrel:
            return "Barrel"
        case .earthClay:
            return "Earth Clay"
        case .grease:
            return "Grease"
        }
    }
    
    var measurementUnit: [String] {
        switch self {
        case .oil:
            return [
                ProductCategoryMeasurementUnit.liter,
                ProductCategoryMeasurementUnit.pieces
            ].map { $0.name }
        case .barrel:
            return [
                ProductCategoryMeasurementUnit.barrels
            ].map { $0.name }
        case .earthClay:
            return [
                ProductCategoryMeasurementUnit.kilogram
            ].map { $0.name }
        case .grease:
            return [
                ProductCategoryMeasurementUnit.kilogram,
                ProductCategoryMeasurementUnit.gram,
                ProductCategoryMeasurementUnit.pieces
            ].map { $0.name }
        }
    }
}

enum ProductCategoryMeasurementUnit {
    case liter
    case pieces
    case kilogram
    case gram
    case barrels
    
    var name: String {
        switch self {
        case .liter:
            return "LTRS"
        case .pieces:
            return "PIECES"
        case .kilogram:
            return "KG"
        case .gram:
            return "GRAM"
        case .barrels:
            return "BARRELS"
        }
    }
}
