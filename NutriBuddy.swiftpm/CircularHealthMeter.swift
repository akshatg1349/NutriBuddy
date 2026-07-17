import SwiftUI

struct CircularHealthMeter: View {
    let value: Int
    var lineWidth: CGFloat = 20
    var size: CGFloat = 300
    
    private var meterScore: Int { max(0, min(100, value)) }
    
    private var meterColor: Color {
        if meterScore > 80 { return .green.opacity(0.85) }
        if meterScore >= 60 { return .yellow.opacity(0.85) }
        return .red.opacity(0.85)
    }
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.18), lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0, to: CGFloat(meterScore) / 100)
                .stroke(meterColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.25), value: meterScore)
            
            Text("\(meterScore)")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.white.opacity(0.95))
        }
        .frame(width: size, height: size)
        .accessibilityLabel("Health Score")
        .accessibilityValue("\(meterScore) out of 100")
    }
}
