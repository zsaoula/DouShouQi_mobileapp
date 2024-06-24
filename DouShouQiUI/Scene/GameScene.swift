import SwiftUI
import SpriteKit
import DouShouQiModel

class GameScene: SKScene {
    
    let boardImage: SKSpriteNode = SKSpriteNode(imageNamed: "boardImage");
    @Published var selectedNode: SKNode?
    let gridSize = (columns: 9, rows: 7)
    var tileSize: CGSize = CGSize(width: 0, height: 0)
    @Published var game: Game?
    @Published var player1: Player?
    @Published var player2: Player?
    var rules: Rules?
    @Published var initialTouch: CGPoint?
    @Published var moveIndicators: [SKShapeNode] = []
    var (rowOrigin, columnOrigin): (Int, Int) = (-1, -1)
    @Published var currentOwner : Owner?
    var originalPosition: CGPoint?
    
    //let gameVM: GameVM?
    
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    override init(size: CGSize) {
        super.init(size: size)
        self.tileSize = CGSize(width: (Int(Float(boardImage.size.width - 40)) / gridSize.columns) , height: Int((Float(boardImage.size.height - 40))) / gridSize.rows)
        self.boardImage.zPosition = -1
        self.scaleMode = .aspectFill
        self.anchorPoint = CGPoint(x: 0.5 , y: 0.5)
        self.addChild(self.boardImage)
        
        
        drawGrid()
        startGame()
        
    }
    
    
    func placeAllPiece(currentBoard: Board?) {
        
        for tabCell in 0..<currentBoard!.grid.count {
            for cell in 0..<currentBoard!.grid[tabCell].count {
                if let animal = currentBoard!.grid[tabCell][cell].piece?.animal {
                    let piece = PieceMipple(imageNamed: animal.imageName, color: (currentBoard!.grid[tabCell][cell].piece?.owner.color)!)
                    piece.setPosition = positionForTile(row: cell, col: tabCell)
                    piece.zPosition = 1
                    piece.owner = currentBoard!.grid[tabCell][cell].piece?.owner
                    self.addChild(piece)
                } else {
                    
                }
                
            }
        }
        
    }
    
    func removeAllPieces(currentBoard: Board?) {
        //guard let currentBoard = currentBoard else { return }
        
        for node in self.children {
            print(node)
            if let mipple = node as? PieceMipple {
                print("toDelete")
                node.removeFromParent()
                
            }
        }
    }


    
    func startGame() {
        player1 = HumanPlayer(withName: "player1", andId: Owner.player1)
        player2 = HumanPlayer(withName: "player2", andId: Owner.player2)
        
        rules = ClassicRules()
        
        Task {
            do {
                game = try Game(withRules: rules!, andPlayer1: player1!, andPlayer2: player2!)
                placeAllPiece(currentBoard: game?.board)
                setupListeners()
                try await game?.start()
            } catch {
                
            }
        }
        
        
    }
    
    func setupListeners() {
        game?.addMoveChosenCallbacksListener { [self] board, move, player  in
            /*DispatchQueue.main.async {
             Task {
             print("testAddMoveCallback")
             }
             }*/
            print("testAddMoveCallback")
            
            if (self.game?.rules.isMoveValid(onBoard: board, withMove: move))! {
                print("testAddMoveCallback YES")
                //removeAllPieces(currentBoard: game?.board)
                
            } else {
                print("testAddMoveCallback NO")
            }
            //self.selectedNode = nil
        
        }
        
        game?.addGameStartedListener { _ in
            print("gameStarted")
        }
        
        game?.addInvalidMoveCallbacksListener { [self] _, move, player, result in
            print("addInvalidMoveCallbacksListener")
            if result {
                            return
                        }
            if let originalPosition = originalPosition {
                let moveBackAction = SKAction.move(to: originalPosition, duration: 0.2)
                selectedNode!.run(moveBackAction)
                selectedNode = nil
            }
        }
        
        game?.addPieceRemovedListener { col, row, piece in
            print("addPieceRemovedListener")
            self.removeMipple(atRow: col, col: row, withPiece: piece)
        }
        
        game?.addGameOverListener { board, result, player in
            print("addGameOverListener")
        }
        
        game?.addPlayerNotifiedListener { board, player in
            print("addPlayerNotifiedListener")
        }
        
    }
    
    func displayMoveIndicators(for moves: [Move]) {
        let indicatorRadius: CGFloat = 10
        for move in moves {
            let indicator = SKShapeNode(circleOfRadius: indicatorRadius)
            indicator.fillColor = currentOwner == .player1 ? .red : .yellow
            indicator.position = positionForTile(row: move.columnDestination, col: move.rowDestination)
            indicator.zPosition = 2
            moveIndicators.append(indicator)
            addChild(indicator)
        }
    }
    
    func removeMoveIndicators() {
        for indicator in moveIndicators {
            indicator.removeFromParent()
        }
        moveIndicators.removeAll()
        //selectedNode = nil
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self.boardImage)
        let touchedNode = atPoint(location)
        //print(touchedNode)
        if let selectedNode = selectedNode {
            self.selectedNode = nil
        }
        
        if touchedNode.name == "pieceMipple" {
            selectedNode = touchedNode
            selectedNode?.zPosition = 10
            initialTouch = CGPoint(x: touchedNode.position.x - location.x, y: touchedNode.position.y - location.y)
            originalPosition = touchedNode.position
            currentOwner = game?.rules.getNextPlayer()
            let gridPositions = getGridPositionForPoint(point: location)
            let moves: [Move] = (game?.rules.getMoves(in: game!.board, of: currentOwner!, fromRow: gridPositions.col, andColumn: gridPositions.row))!
            (rowOrigin, columnOrigin) = (gridPositions.col, gridPositions.row)
            displayMoveIndicators(for: moves)
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, let node = selectedNode, let initialOffset = initialTouch else { return }
        let location = touch.location(in: self.boardImage)
        selectedNode!.zPosition = 10
        node.position = CGPoint(x: location.x + initialOffset.x, y: location.y + initialOffset.y)
        
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, let node = selectedNode else { return }
        let location = touch.location(in: self.boardImage)
        let gridPosition = getGridPositionForPoint(point: location)
        
        let moveToTest = Move(of: currentOwner!, fromRow: rowOrigin, andFromColumn: columnOrigin, toRow: gridPosition.col, andToColumn: gridPosition.row)
        print((rowOrigin, columnOrigin))
        print(gridPosition)
        //let moveValid = rules?.isMoveValid(onBoard: game!.board, withMove: moveToTest) ?? false
        //print("moveValid ? : \(moveValid)")
        
        
       // if moveValid {
            let globalPosition = positionForTile(row: gridPosition.row, col: gridPosition.col)
            
            let localPosition = node.parent!.convert(globalPosition, from: self)
            //node.scene?.anchorPoint = CGPoint(x: 0.5, y: 0.5)
            
            let moveAction = SKAction.move(to: localPosition, duration: 0)
            node.run(moveAction)
            
        //print(getGridPositionForPoint(point: boardImage.convert(node.position, to: self)))
            let playerPlayed = game?.players[currentOwner!]
            Task {
                do {
                    try! await (playerPlayed as! HumanPlayer).chooseMove(moveToTest)
                }
            }
        /*} else {
            if let originalPosition = originalPosition {
                let moveBackAction = SKAction.move(to: originalPosition, duration: 0.2)
                node.run(moveBackAction)
            }
        }*/
        //selectedNode = nil
        initialTouch = nil
        selectedNode!.zPosition = 1
        removeMoveIndicators()
    }
    
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        //selectedNode = nil
        initialTouch = nil
    }
    
    func getGridPositionForPoint(point: CGPoint) -> (row: Int, col: Int) {
        let col = Int((point.x + tileSize.width * CGFloat(gridSize.columns) / 2) / tileSize.width)
        let row = Int((point.y + tileSize.height * CGFloat(gridSize.rows) / 2) / tileSize.height)
        
        return (row, col)
    }
    
    func positionForTile(row: Int, col: Int) -> CGPoint {
        let x = CGFloat(col) * tileSize.width - tileSize.width * CGFloat(gridSize.columns) / 2 + tileSize.width / 2
        let y = CGFloat(row) * tileSize.height - tileSize.height * CGFloat(gridSize.rows) / 2 + tileSize.height / 2
        
        return CGPoint(x: x, y: y)
    }
    
    
    func drawGrid() {
        let lineWidth: CGFloat = 2.0
        let gridColor: UIColor = .black
        
        for col in 0...gridSize.columns {
            let startPoint = CGPoint(x: CGFloat(col) * tileSize.width - tileSize.width * CGFloat(gridSize.columns) / 2, y: -boardImage.size.height / 2)
            let endPoint = CGPoint(x: startPoint.x, y: boardImage.size.height / 2)
            let path = CGMutablePath()
            path.move(to: startPoint)
            path.addLine(to: endPoint)
            
            let lineNode = SKShapeNode(path: path)
            lineNode.strokeColor = gridColor
            lineNode.lineWidth = lineWidth
            lineNode.zPosition = 1
            self.addChild(lineNode)
        }
        
        for row in 0...gridSize.rows {
            let startPoint = CGPoint(x: -boardImage.size.width / 2, y: CGFloat(row) * tileSize.height - tileSize.height * CGFloat(gridSize.rows) / 2)
            let endPoint = CGPoint(x: boardImage.size.width / 2, y: startPoint.y)
            let path = CGMutablePath()
            path.move(to: startPoint)
            path.addLine(to: endPoint)
            
            let lineNode = SKShapeNode(path: path)
            lineNode.strokeColor = gridColor
            lineNode.lineWidth = lineWidth
            lineNode.zPosition = 1
            self.addChild(lineNode)
        }
    }
    
    /*func removeMipple(atRow row: Int, col: Int, withPiece piece: Piece) {
        print(row)
        print(col)
        print(piece)
        let targetPosition = positionForTile(row: col, col: row)
        let localPosition = selectedNode!.parent!.convert(targetPosition, from: boardImage)
        print("targetPosition")
        print(targetPosition)
        print("localPosition")
        print(localPosition)
        print(getGridPositionForPoint(point: targetPosition))
        for child in self.children {
            print((child as? PieceMipple)?.imageNode)
            print((child as? PieceMipple)?.owner)
            print(getGridPositionForPoint(point: child.position))
            print(child.position)
            //if let mipple = child as? PieceMipple, getGridPositionForPoint(point:mipple.position) == (row,col), mipple.owner == piece.owner {
            if let mipple = child as? PieceMipple, getGridPositionForPoint(point:mipple.position) == (col,row) {
            //if let mipple = child as? PieceMipple {
                child.removeFromParent()
            }
        }
    }*/
    
    func removeMipple(atRow row: Int, col: Int, withPiece piece: Piece) {
        let targetPosition = positionForTile(row: col, col: row)
        let localPosition = boardImage.convert(targetPosition, from: self)
        print("targetPosition: \(targetPosition)")
        print("localPosition: \(localPosition)")
        
        for child in self.children {
            if let mipple = child as? PieceMipple {
                let childPosition = boardImage.convert(mipple.position, from: self)
                print("Child Name: \(mipple.imageNode)")
                print("Child position: \(childPosition)")
                print("Child Grid position: \(getGridPositionForPoint(point: childPosition))")
                if getGridPositionForPoint(point: childPosition) == (col, row) && mipple.owner == piece.owner {
                    mipple.removeFromParent()
                }
            }
        }
    }



    
}
