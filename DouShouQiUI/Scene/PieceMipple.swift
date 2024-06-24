//
//  PieceMipple.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 31/05/2024.
//

import SpriteKit
import DouShouQiModel
import Combine

class PieceMipple: SKNode {
    
    let imageNode: SKSpriteNode
    let color: SKColor = .red
    var owner: Owner?
    var positionChanged = PassthroughSubject<CGPoint, Never>()
        
    var setPosition: CGPoint? {
        didSet {
            self.position = setPosition!
        }
    }

    required init?(coder aDecoder: NSCoder) {
        self.imageNode = SKSpriteNode()
        super.init(coder: aDecoder)
    }
    
    init(imageNamed: String, color: SKColor) {
        self.imageNode = SKSpriteNode(imageNamed: imageNamed)
        self.imageNode.name = "pieceMipple"
        
        super.init()
        //self.scene?.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        self.addChild(imageNode)
        let ellipse = SKShapeNode(ellipseIn: imageNode.frame)
        ellipse.strokeColor = color
        ellipse.lineWidth = imageNode.size.width / 10
        ellipse.zPosition = imageNode.zPosition - 1
        imageNode.addChild(ellipse)
    }
}
