//
//  OwnerExtension.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 12/06/2024.
//

import Foundation
import DouShouQiModel
import SpriteKit

extension Owner {
    var color: SKColor {
        switch self {
            case .player1:
                return .red
            case .player2:
                return .yellow
            case .noOne:
                return .black
            default:
                return .gray
        }
    }
}
