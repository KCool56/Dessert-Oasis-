//
//  OrderConfirmationView.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/14/25.
//

import SwiftUI

struct OrderConfirmationView: View {
    let coffee: Coffee
    let customerName: String
    
    var body: some View {

        ZStack {
   //         Color(.dbrown)
        //        .ignoresSafeArea(.all)
           VStack{
        //        Image("logo")
         //           .resizable()
         //           .scaledToFit()
         //           .frame(width:150, height:150)
                Text("Hi \(customerName)! \nYou ordered a \(coffee.size.rawValue) \(coffee.name)  with \(coffee.milk.rawValue) milk.")
                    .font(Font.custom("DIN-Condensed-Bold", size:24))
                
                Text("The price is $\(coffee.calculatePrice(),specifier:"%.2f")")
                    .font(Font.custom("DIN-Condensed-Bold", size:24))
                if let specialRequests = coffee.specialRequests{
                    Text("Your special request is \(specialRequests)")
                        .font(Font.custom("DIN-Condensed-Bold", size:24))
                    
                    Image("DOCR")
 //                       .resizable()
 //                       .scaledToFit()
 //                       .frame(width:150, height:150)
                    
                }
                
            }
        }
        
    }
}

#Preview {
    OrderConfirmationView(coffee:Coffee(name:"Hot Chocolate", assetName:"hot chocolate"),customerName:"Ky")
}
