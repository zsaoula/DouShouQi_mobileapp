//
//  PieceExtension.swift
//  DouShouQiUI
//
//  Created by Zakariya SAOULA on 11/06/2024.
//

import Foundation
import DouShouQiModel

extension Animal {
    var imageName: String {
        switch self {
            case .rat:
                return "ratMeeple"
            case .cat:
                return "catMeeple"
            case .dog:
                return "dogMeeple"
            case .wolf:
                return "wolfMeeple"
            case .leopard:
                return "leopardMeeple"
            case .tiger:
                return "tigerMeeple"
            case .lion:
                return "lionMeeple"
            case .elephant:
                return "elephantMeeple"
            default:
                return "none"
        }
    }
}
