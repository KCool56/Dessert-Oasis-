//
//  methodExampleView.swift
//  Dessert Oasis 3
//
//  Created by Kylier Love on 10/22/25.
//

import SwiftUI

struct methodExampleView: View {
    // some properties in here
    var num = 2
    var body: some View {
        VStack {
            Text("\(num)")
        }
    }
    // some methods
    func multiply() -> Int {
       return  num * 5
    }
}

#Preview {
    methodExampleView()
}
