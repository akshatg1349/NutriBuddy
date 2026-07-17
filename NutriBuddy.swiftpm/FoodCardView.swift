import SwiftUI

struct FoodCardView: View {
    let food: FoodItem
    let isSelected: Bool
    
    private let cardW: CGFloat = 120
    private let cardH: CGFloat = 120
    
    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                Rectangle().fill(Color.clear)
                Text(food.emoji)
                    .font(.system(size: 62))
            }
            .frame(height: 92)
            
            Text(food.name)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.92))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            
        }
        .frame(width: cardW, height: cardH)
        .contentShape(Rectangle())
    }
}
