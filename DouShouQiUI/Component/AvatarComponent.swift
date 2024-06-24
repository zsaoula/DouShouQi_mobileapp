//
//  AvatarComponent.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 28/05/2024.
//

import SwiftUI
import DouShouQiModel

struct AvatarComponent: View {
    let width: CGFloat
    let height: CGFloat
    let imageName: String
    let playerName: String
    let isWinner: Bool

    var body: some View {
        VStack {
            Image(imageName)
                .resizable()
                .frame(width: width, height: height)
                .aspectRatio(contentMode: .fit)
                .clipShape(Circle())
                .overlay(Circle().stroke(isWinner ? Color.green : Color.red, lineWidth: 5))
            Text(playerName)
                .font(.caption)
        }
    }
}

struct AvatarComponent_Previews: PreviewProvider {
    static var previews: some View {
        AvatarComponent(width: 200, height: 200, imageName: "defaultAvatar", playerName: "Player1", isWinner: false)
    }
}
