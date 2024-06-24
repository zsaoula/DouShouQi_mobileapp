//
//  ButtonComponent.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 24/05/2024.
//

import SwiftUI

struct ButtonComponent: View {
    let title: String
    
    var body: some View {
            Text(title)
                .font(.custom("AmericanTypewriter", size: 30))
                .fontWeight(.semibold)
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                        LinearGradient(gradient: Gradient(colors: [Color.orangeButton, Color.yellowButton]), startPoint: .top, endPoint: .bottom)
                )
                .foregroundColor(Color.backgroundMenuColor)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .shadow(color: .gray, radius: 5, x: 0, y: 5)
        .padding(.horizontal)
        .shadow(radius: 10)
    }
}

struct ButtonComponent_Previews: PreviewProvider {
    static var previews: some View {
        ButtonComponent(title: "Play")
    }
}
