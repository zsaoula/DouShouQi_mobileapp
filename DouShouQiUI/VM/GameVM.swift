//
//  GameVM.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 24/06/2024.
//

import Foundation
import DouShouQiModel

class GameVM: Identifiable, ObservableObject {
    @Published var game: Game?
    var gameScene : GameScene
    
    init(gameScene: GameScene) {
        self.gameScene = gameScene
        
    }
    
    
}
