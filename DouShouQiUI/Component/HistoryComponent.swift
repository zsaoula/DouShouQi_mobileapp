//
//  HistoryComponent.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 28/05/2024.
//

import SwiftUI

struct HistoryComponent: View {
    var body: some View {
        HStack {
            AvatarComponent(width: 200, height: 200, imageName: "defaultAvatar", playerName: "Plater1", isWinner: true)
        }
    }
}

struct HistoryComponent_Previews: PreviewProvider {
    static var previews: some View {
        HistoryComponent()
    }
}
