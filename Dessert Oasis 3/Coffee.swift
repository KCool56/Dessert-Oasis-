//
//  Coffee.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/13/25.
//

import Foundation
struct Coffee: Hashable {
    var name: String
    var assetName: String
    var size: Size = .small
    var milk: Milk = .oat
    var sugar: Int = 0
    var Iced:Bool = false
    var specialRequests : String?
    
    func calculatePrice()-> Double{
        let price = size.basePrice
        let taxRate = 0.06
        
        return price + (price * taxRate)
    }
}
