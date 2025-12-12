//
//  CustomizationView.swift
//  Dessert Oasis
//
//  Created by Kylier Love on 10/14/25.
//

import SwiftUI

struct CustomizationView: View {
    @State var coffee:Coffee
    @State var customerName: String = ""
    @State var showingSheet = false
    @State private var specialRequest : String = ""
    var body: some View {
        ZStack{
            Color(.dbrown)
                .ignoresSafeArea(.all)
            VStack (spacing:0){
                Spacer()
                Image(coffee.assetName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .scaledToFit()
                    .frame(height: 250)
                    .border(Color.black, width:6)
                Spacer()
                    .frame(height:12)
                // ZStack issues? We need to move the image to the top, but Spacer() is not moving image to the top :(
                Text("Size")
                    .font(Font.custom("DIN-Condensed-Bold", size:35))
                
                
                Spacer()
                    .frame(height:12)
                Picker ("Size", selection: $coffee.size){
                    ForEach(Size.allCases, id:\.self) {
                        Text($0.rawValue.capitalized)
                    }
                }
                .pickerStyle(.segmented)
                Text ("Milk")
                    .font(Font.custom("DIN-Condensed-Bold", size:35))
    
                Spacer()
                    .frame(height:12)
                Picker ("Milk", selection: $coffee.milk){
                    ForEach (Milk.allCases, id:\.self){
                        Text($0.rawValue.capitalized)
                        Spacer()
                            .frame(height:12)
                    }
                }.pickerStyle(.segmented)
                    
                Stepper("Sugar: \(coffee.sugar)", value:$coffee.sugar, in:0...3)
                    .padding()
                    .font(Font.custom("DIN-Condensed-Bold", size:30))
                Spacer()
                    .frame(height:12)
                Toggle("Iced", isOn:$coffee.Iced)
                    .padding()
                    .font(Font.custom("DIN-Condensed-Bold", size:30))
                TextField("Customer name", text: $customerName)
                    .padding()
                    .background(Color.white)
                    .border(Color.black, width:4)
                    
                Spacer()
                    .safeAreaInset(edge:.bottom, alignment:.center) {
                    TextField("Special request", text:$specialRequest)
                        .padding()
                        .background(Color.white)
                        .border(Color.black, width:4)
                }
                
                
                Button ("Review Order"){
                    updateOrder()
                    showingSheet.toggle()
                }
                .padding()
//                .buttonStyle(.bordered)
//                .tint(.white)
                .background(Color.bgray)
                .clipShape(Capsule())
                .foregroundColor(.black)
                .font(Font.custom("DIN-Condensed-Bold", size:20))
                .padding()
                
            }
            .sheet(isPresented:$showingSheet){
                OrderConfirmationView(coffee:coffee, customerName: customerName)
                
            }
            
        }
        
        
    }
    func updateOrder(){
        if specialRequest != "" {
            coffee.specialRequests = specialRequest
        }
    }
}




#Preview {
    CustomizationView(coffee:Coffee(name:"Hot Chocolate", assetName:"hot chocolate"))
}
