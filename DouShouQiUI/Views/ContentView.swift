//
//  ContentView.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 24/05/2024.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Spacer()
            VStack {
                Text("DouShouQi")
                    .font(.custom("GillSans", size: 50))
                    .fontWeight(.bold)
                    .foregroundColor(Color.orange)
                    .padding()
                    .shadow(radius: 10)
                VStack(spacing: 20) {
                    NavigationLink {
                        GameView()
                    } label: {
                        ButtonComponent(title: "Play")
                    }
                    
                    
                    NavigationLink {
                        HistoryView()
                    } label:
                     {
                        ButtonComponent(title: "History")
                        }
                    }
                    
                }
                Spacer()
            }
        }
    }


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
