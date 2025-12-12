//
//  CoffeeTileView.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/13/25.
//

import SwiftUI

struct CoffeeTileView: View {
    var coffee: Coffee
    var body: some View {
        ZStack{
            
//            Color.dbrown
//                .ignoresSafeArea()
            
            
            VStack{
                Image(coffee.assetName)
                    .resizable()
                    //.border(Color.black, width:5)
                    .clipShape(RoundedRectangle(cornerRadius:25))
                    .scaledToFit()
                   // .padding()
                    .frame(width:190, height:148)
                    .overlay(
                        RoundedRectangle(cornerRadius:25)
                            .stroke(.black, lineWidth:6)
                            .frame(width:150, height:150)
                    )
                    
                    
                Text(coffee.name)
                    .padding()
                    .foregroundStyle(Color.black)
                    .font(Font.custom("DIN-Condensed-Bold", size:36))
                    
                
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius:25)
                    .foregroundStyle(.white)
                    //.border(Color.black, width:8)
                    //.padding()
                    //.frame(width:300, height:300)
                   
                
                
            )
            .overlay(
                RoundedRectangle(cornerRadius:25)
                    .stroke(.black, lineWidth:8)
                    
            )
        }
        .padding()
        
    }
}

#Preview {
    CoffeeTileView(coffee: Coffee (name: "Hot Chocolate", assetName: "hot chocolate"))
}
