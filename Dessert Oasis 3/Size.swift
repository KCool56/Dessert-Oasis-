//
//  Size.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/15/25.
//

import Foundation
enum Size: String, CaseIterable {
    case small
    case medium
    case large

    var basePrice : Double{
        switch self{
        case .small:
            return 4.5
        case .medium:
            return 4.75
        case .large:
            return 5
        }
    }
}
enum Milk: String, CaseIterable {
    case almond 
    case oat
    case coconut
}
