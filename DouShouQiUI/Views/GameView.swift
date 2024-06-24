//
//  GameView.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 31/05/2024.
//

import SwiftUI
import SpriteKit

struct GameView: View {
    var gameScene: GameScene = GameScene(size: CGSize(width: 900, height: 1800))
    
    var body: some View {
        SpriteView(scene: gameScene)
            .rotationEffect(.degrees(-90))
            .frame(width: 500, height: 900)
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
    }
}
