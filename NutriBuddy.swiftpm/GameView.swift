import SwiftUI

struct GameView: View {
    @EnvironmentObject private var vm: GameViewModel
    
    private let meterSize: CGFloat = 200
    private let meterLineWidth: CGFloat = 16
    
    var body: some View {
        GeometryReader { geo in
            let size = geo.size
            
            let meterX = size.width * 0.50
            let meterY = size.height * 0.50
            
            ZStack {
                GlassBackground()
                    .ignoresSafeArea()
                
                switch vm.phase {
                    
                case .playing:
                    ZStack {
                        if vm.showFeedback {
                            ZStack {
                                vm.feedbackColor
                                    .opacity(0.20)
                                    .ignoresSafeArea()
                                
                                Rectangle()
                                    .fill(.ultraThinMaterial)
                                    .opacity(0.18)
                                    .ignoresSafeArea()
                            }
                        }
                        
                        VStack(spacing: 12) {
                            GlassCard(padding: 14) {
                                HUDView(
                                    score: vm.score,
                                    targetScore: vm.targetScore,
                                    turnsRemaining: vm.turnsRemaining,
                                    streak: vm.streak
                                )
                            }
                            .padding(.horizontal)
                            .padding(.top, 12)
                            
                            Spacer()
                            
                            GeometryReader { g in
                                let totalW = g.size.width
                                let spacing: CGFloat = 22
                                let slots = 3
                                
                                let rowH: CGFloat = 240
                                let cardH: CGFloat = 140
                                let characterW: CGFloat = 200
                                
                                let maxCardW: CGFloat = 140
                                let minCardW: CGFloat = 90
                                
                                let availableForCards = totalW - characterW - spacing * CGFloat(slots)
                                let rawCardW = availableForCards / CGFloat(slots)
                                let cardW = min(maxCardW, max(minCardW, rawCardW))
                                let contentW = characterW + (CGFloat(slots) * cardW) + (CGFloat(slots-1) * spacing)
                                
                                HStack(alignment: .bottom, spacing: spacing) {
                                    
                                    CharacterView(
                                        imageName: vm.characterImageName,
                                        shouldJump: vm.shouldJump
                                    )
                                    
                                    ForEach(0..<slots, id: \.self) { idx in
                                        if idx < vm.foods.count {
                                            let food = vm.foods[idx]
                                            let isSelected = vm.selectedFoodID == food.id
                                            let hasSelection = vm.selectedFoodID != nil
                                            let isDisabled = hasSelection && !isSelected
                                            
                                            Button {
                                                vm.chooseFood(food, in: size)
                                            } label: {
                                                FoodCardView(food: food, isSelected: isSelected)
                                                    .frame(width: cardW, height: cardH)
                                                    .scaleEffect(isSelected ? 1.06 : 1.0)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 18)
                                                            .stroke(vm.feedbackColor.opacity(isSelected ? 1 : 0), lineWidth: 4)
                                                    )
                                                    .shadow(radius: isSelected ? 14 : 0)
                                                    .animation(.easeInOut(duration: 0.2), value: isSelected)
                                            }
                                            .buttonStyle(
                                                SelectedGlassPillStyle(
                                                    isHealthy: food.isHealthy,
                                                    isSelected: isSelected
                                                )
                                            )
                                            .disabled(isDisabled)
                                            .opacity(isDisabled ? 0.45 : 1.0)
                                            .accessibilityElement(children: .ignore)
                                            .accessibilityLabel(food.name)

                                        } else {
                                            Color.clear
                                                .frame(width: cardW, height: cardH)
                                        }
                                    }
                                }
                                .frame(width: contentW, height: rowH)
                                .frame(maxWidth: .infinity)
                            }
                            .frame(height: 240)
                            .padding(.horizontal)
                            .padding(.bottom, 28)
                        }
                        
                        CircularHealthMeter(
                            value: vm.health,
                            lineWidth: meterLineWidth,
                            size: meterSize
                        )
                        .position(x: meterX, y: meterY)
                        
                        if vm.showFeedback {
                            GlassCard(padding: 14) {
                                FeedbackBanner(
                                    title: vm.feedbackTitle,
                                    subtitle: vm.feedbackSubtitle
                                )
                            }
                            .frame(maxWidth: min(size.width - 40, 520))
                            .position(x: meterX, y: meterY - meterSize)
                        }
                    }
                    
                case .won:
                    ResultScreen(
                        title: "You Win",
                        imageName: "Trophy",
                        score: vm.score,
                        health: vm.health,
                        streak: vm.streak,
                        bottomMessage: "You built healthier habits!",
                        buttonTitle: "Play Again",
                        onTap: { vm.start(in: size) }
                    )
                    
                case .lost:
                    ResultScreen(
                        title: "Try Again",
                        imageName: "Retry",
                        score: vm.score,
                        health: vm.health,
                        streak: vm.streak,
                        bottomMessage: "Aim for balance and build your streak!",
                        buttonTitle: "Retry",
                        onTap: { vm.start(in: size) }
                    )
                case .ready:
                    EmptyView()
                }
            }
        }
    }
}

private struct ResultScreen: View {
    let title: String
    let imageName: String
    let score: Int
    let health: Int
    let streak: Int
    let bottomMessage: String
    let buttonTitle: String
    let onTap: () -> Void
    
    var body: some View {
        VStack(spacing: 14) {
            HStack(spacing: 10) {
                Text(title)
                    .foregroundStyle(.white)
                
               Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
            }
                .font(.system(size: 44, weight: .bold))
                .foregroundStyle(.white)
            
            VStack(spacing: 6) {
                Text("Healthy Choices Made: \(score)")
                    .foregroundStyle(.white)
                
                Text("Health Meter: \(health)%")
                    .foregroundStyle(.white)
                
                Text("Healthy Streak: \(streak)")
                    .foregroundStyle(.white)
            }
            .font(.headline)
            .multilineTextAlignment(.center)
            .foregroundStyle(.white.opacity(0.9))
            
            Text(bottomMessage)
                .font(.title3.weight(.semibold))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.88))
                .padding(.top, 4)
            
            Button(action: onTap) {
                HStack(spacing: 10) {
                    Image(systemName: "arrow.clockwise")
                    Text(buttonTitle)
                }
                .font(.title3.weight(.bold))
                .padding(.horizontal, 22)
                .padding(.vertical, 14)
            }
            .buttonStyle(GlassButtonStyle())
            .padding(.top, 10)
        }
        .padding()
        .frame(maxWidth: 520)
        .background(GlassSheet())
        .padding(.horizontal)
    }
}

private struct FeedbackBanner: View {
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
            
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
        }
        .accessibilityElement(children: .combine)
    }
}

struct CharacterView: View {
    let imageName: String
    let shouldJump: Bool
    
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .offset(y: shouldJump ? -22 : 0)
            .animation(.interpolatingSpring(stiffness: 250, damping: 10), value: shouldJump)
            .transaction { tx in
                tx.animation = nil
            }
            .id(imageName)
            .accessibilityLabel(accessibilityText)
            .accessibilityAddTraits(.isImage)
    }
    
    private var accessibilityText: String {
        switch imageName {
        case "buddy_eating":
            return "Pick one of the food card"
        case "buddy_happy":
            return "Excellent Choice"
        case "buddy_sad":
            return "Make a better choice next time"
        default:
            return "Buddy"
        }
    }
}


