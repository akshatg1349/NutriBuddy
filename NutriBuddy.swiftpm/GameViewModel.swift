import SwiftUI

@MainActor
final class GameViewModel: ObservableObject {
    
    @Published var shouldJump = false
    @Published var characterImageName: String = "buddy_eating"
    @Published var isShowingResult = false
    
    @Published var phase: GamePhase = .ready
    @Published var characterX: CGFloat = 80
    
    @Published var foods: [FoodItem] = []
    @Published var health: Int = 70
    @Published var score: Int = 0
    @Published var streak: Int = 0
    @Published var turnsRemaining: Int = 15
    
    @Published var selectedFoodID: UUID?
    @Published var carriedFoodEmoji: String?
    
    @Published var feedbackColor: Color = .clear
    @Published var feedbackTitle: String = ""
    @Published var feedbackSubtitle: String = ""
    @Published var showFeedback = false
    
    let targetScore = 10
    private let maxHealth = 100
    private let minHealth = 0
    private var groundY: CGFloat = 0
    private var moodTask: Task<Void, Never>?
    private let feedbackDurationNs: UInt64 = 5_000_000_000
    
    func start(in size: CGSize) {
        groundY = size.height * 0.72
        reset()
        phase = .playing
        foods = spawnChoices(count: 3, in: size)
    }
    
    func reset() {
        foods.removeAll()
        health = 70
        score = 0
        streak = 0
        turnsRemaining = 15
        selectedFoodID = nil
        carriedFoodEmoji = nil
        showFeedback = false
        characterImageName = "buddy_eating"
        shouldJump = false
    }
    
    func chooseFood(_ food: FoodItem, in size: CGSize) {
        guard phase == .playing,
              !isShowingResult,
              selectedFoodID == nil,
              foods.contains(food) else { return }
        
        if food.isHealthy {
            triggerJump()
            setMood("buddy_happy")
        } else {
            setMood("buddy_sad")
        }
        
        selectedFoodID = food.id
        isShowingResult = true
        Task {
            await eat(food, in: size)
        }
    }
    
    private func triggerJump() {
        shouldJump = true
        Task {
            try? await Task.sleep(nanoseconds: 350_000_000)
            shouldJump = false
        }
    }
    
    private func setMood(_ image: String) {
        characterImageName = image
        moodTask?.cancel()
        moodTask = Task {
            try? await Task.sleep(nanoseconds: 5_000_000_000)
            characterImageName = "buddy_eating"
        }
    }
    
    private func eat(_ food: FoodItem, in size: CGSize) async {
        turnsRemaining -= 1
        
        if food.isHealthy {
            streak += 1
        } else {
            streak = 0
        }
        
        let deltaHealth = food.isHealthy ? 8 : -14
        let deltaScore = food.isHealthy ? 1 : 0
        
        health = clamp(health + deltaHealth, min: minHealth, max: maxHealth)
        score += deltaScore
        
        showFeedback(
            isHealthy: food.isHealthy,
            food: food,
            deltaHealth: deltaHealth,
            deltaScore: deltaScore
        )
        
        try? await Task.sleep(nanoseconds: feedbackDurationNs)
        
        selectedFoodID = nil
        
        if health <= 0 { phase = .lost }
        else if score >= targetScore { phase = .won }
        else if turnsRemaining <= 0 { phase = .lost }
        else {
            foods = spawnChoices(count: 3, in: size)
        }
        
        isShowingResult = false
    }
    
    private func showFeedback(
        isHealthy: Bool,
        food: FoodItem,
        deltaHealth: Int,
        deltaScore: Int
    ) {
        feedbackColor = isHealthy ? .green : .red
        
        if food.nutritionScore >= 80 {
            feedbackTitle = "Excellent choice!"
        } else if food.nutritionScore >= 60 {
            feedbackTitle = "Good choice!"
        } else {
            feedbackTitle = "Try a healthier pick!"
        }
        
        let healthPart = deltaHealth >= 0 ? "+\(deltaHealth) health" : "\(deltaHealth) health"
        let scorePart = deltaScore > 0 ? "+\(deltaScore) score" : "+0 score"
        
        // Encouragement line based on streak
        let encouragement: String
        if isHealthy {
            switch streak {
            case 1: encouragement = "Nice start!"
            case 2: encouragement = "Two in a row!"
            case 3: encouragement = "Three healthy picks!"
            case 4...: encouragement = "Amazing streak: \(streak)!"
            default: encouragement = ""
            }
        } else {
            encouragement = "Streak reset - you’ve got this!"
        }
        
        let encouragementLine = encouragement.isEmpty ? "" : "\(encouragement)\n"
        feedbackSubtitle = "\(encouragementLine)\(food.name): \(healthPart), \(scorePart)\n\(food.funFact)"
        
        withAnimation(.easeInOut(duration: 0.3)) {
            showFeedback = true
        }
        
        Task {
            try? await Task.sleep(nanoseconds: feedbackDurationNs)
            withAnimation(.easeOut(duration: 0.2)) {
                showFeedback = false
            }
        }
    }
    
    private func spawnChoices(count: Int, in size: CGSize) -> [FoodItem] {
        // Split catalog by healthiness
        let healthy = FoodCatalog.items.filter { $0.nutritionScore >= 60 }
        let unhealthy = FoodCatalog.items.filter { $0.nutritionScore < 60 }
        
        guard count == 3, !healthy.isEmpty, !unhealthy.isEmpty else {
            let picks = Array(FoodCatalog.items.shuffled().prefix(count))
            return picks.map {
                FoodItem(
                    name: $0.name,
                    emoji: $0.emoji,
                    category: $0.category,
                    nutritionScore: $0.nutritionScore,
                    funFact: $0.funFact,
                    x: CGFloat.random(in: 80...(size.width - 80)),
                    y: groundY
                )
            }
        }
        
        // Pick 1 guaranteed healthy + 1 guaranteed unhealthy
        let firstHealthy = healthy.randomElement()!
        let firstUnhealthy = unhealthy.randomElement()!
        
        // Build remaining pool
        let usedNames: Set<String> = [firstHealthy.name, firstUnhealthy.name]
        let remaining = FoodCatalog.items.filter { !usedNames.contains($0.name) }
        
        // Pick the 3rd from remaining
        let third = remaining.randomElement()!
        
        let picks: [FoodTemplate] = [firstHealthy, firstUnhealthy, third].shuffled()
        
        return picks.map {
            FoodItem(
                name: $0.name,
                emoji: $0.emoji,
                category: $0.category,
                nutritionScore: $0.nutritionScore,
                funFact: $0.funFact,
                x: CGFloat.random(in: 80...(size.width - 80)),
                y: groundY
            )
        }
    }
    
    private func clamp<T: Comparable>(_ v: T, min: T, max: T) -> T {
        Swift.max(min, Swift.min(max, v))
    }
}
