//
//  ARView.swift
//  DouShouQiUI
//
//  Created by user on 24/06/2024.
//

import SwiftUI
import RealityKit
import ARKit
import DouShouQiModel

class AR : ARView {
    
    required init(frame frameRect: CGRect) {
        super.init(frame: frameRect)
    }
    
    required init?(coder decoder: NSCoder) {
        super.init(coder: decoder)
        let configuration = ARWorldTrackingConfiguration()
        configuration.planeDetection = [.vertical]
        self.session.run(configuration)
    }
    
}
