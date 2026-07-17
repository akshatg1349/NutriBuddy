import SwiftUI

struct HUDView: View {
    let score: Int
    let targetScore: Int
    let turnsRemaining: Int
    let streak: Int
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Score: \(score) / \(targetScore)")
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    Text("Turns Remaining: \(turnsRemaining)")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    streakText
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    streakMessage
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.9))
                }
            }
        }
    }
    
    private var streakText: some View {
        HStack(spacing: 4) {
            Text("Streak: \(streak)")
            
            if streak > 0 {
                Image(systemName: "flame.fill")
                    .foregroundStyle(.orange)
            }
        }
    }
    
    private var streakMessage: some View {
        HStack(spacing: 4) {
            switch streak {
            case 0:
                Text("Make a healthy choice!")
                
            case 1:
                Text("Nice start!")
                Image(systemName: "star.circle.fill")
                    .foregroundStyle(.yellow)
                
            case 2:
                Text("You're on a roll!")
                Image(systemName: "bolt.fill")
                    .foregroundStyle(.yellow)
                
            case 3:
                Text("Great choices!")
                Image(systemName: "flame.fill")
                    .foregroundStyle(.orange)
                
            case 4...:
                Text("Amazing streak!")
                Image(systemName: "rocket.fill")
                    .foregroundStyle(.mint)
                
            default:
                EmptyView()
            }
        }
    }
}
