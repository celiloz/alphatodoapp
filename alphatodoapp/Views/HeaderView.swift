//
//  HeaderView.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        ZStack{
            Image("alpha-logo")
                .resizable()
                .frame(width: 150, height: 150)
            Text("Alpha")
                .font(.system(size: 50))
                .fontWeight(.bold)
                .padding(.top,30)
                .foregroundColor(.cyan)
        }.padding(.top,100)
    }
}

#Preview {
    HeaderView()
}
