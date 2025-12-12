//
//  ContentView.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/13/25.
//

import SwiftUI

struct ContentView: View {
    var coffee: [Coffee] = [
        Coffee (name:"Iced Coffee",assetName:"iced coffee"),
        Coffee(name:"Hot Chocolate", assetName: "hot chocolate"),
        Coffee(name: "Cappuccino", assetName:"cappuccino")
    ]
    var body: some View {
    
        NavigationStack {
            ZStack {
                Color.dbrown
                    .ignoresSafeArea()
                VStack{
                    HStack {
                        Spacer()
                        VStack {
                            Image("logo")
                                .resizable()
                                .frame(width:100, height:100)
                            Spacer()
                        }
                    }
                    VStack {
                        Text("DESSERT OASIS")
                            .font(Font.custom("DIN-Condensed-Bold", size:30))
                        Spacer()
                        Text("Welcome!")
                            .font(Font.custom("DIN-Condensed-Bold", size:30))
                        Spacer()
                            .frame(height:24)
                           
                    }
                    VStack {
                        Text("Select your brew!")
                            .font(Font.custom("DIN-Condensed-Bold", size:30))
                        Spacer()
                        
                            
                    }
                
                    VStack {
                        Spacer()
                            
                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(coffee, id:\.self) {coffee in
                                    NavigationLink{
                                        CustomizationView(coffee: Coffee (name:coffee.name, assetName:coffee.assetName))
                                        
                                        
                                        
                                    } label: {
                                        CoffeeTileView (coffee: Coffee(name:coffee.name,assetName:coffee.assetName))
                                    }
                                    
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
    
}
        
    
