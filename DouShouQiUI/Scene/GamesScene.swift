import SwiftUI
import SpriteKit
import DouShouQiModel
import Foundation

class GamesScene: SKScene {
    
    let boardImage: SKSpriteNode = SKSpriteNode(imageNamed: "boardImage");
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    override init(size: CGSize) {
        super.init(size: size)
        self.boardImage.zPosition = -2
        //self.boardImage.zRotation = .pi / 2
        self.scaleMode = .aspectFill
        self.anchorPoint = CGPoint(x: 0.5 , y: 0.5)
        self.addChild(self.boardImage)
        
    }
}
