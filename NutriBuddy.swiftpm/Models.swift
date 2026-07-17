import SwiftUI

enum FoodCategory: String, CaseIterable, Identifiable {
    case fruit = "Fruit"
    case veggie = "Veggie"
    case protein = "Protein"
    case grain = "Whole Grain"
    case treat = "Treat"
    
    var id: String { rawValue }
}

struct FoodItem: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let emoji: String
    let category: FoodCategory
    let nutritionScore: Int
    let funFact: String
    
    var x: CGFloat
    var y: CGFloat
    var isHealthy: Bool { nutritionScore >= 60 }
}

enum GamePhase: Equatable {
    case ready
    case playing
    case won
    case lost
}
