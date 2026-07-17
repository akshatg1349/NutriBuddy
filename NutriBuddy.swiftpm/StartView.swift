import SwiftUI

struct CalloutLine {
    let systemName: String
    let text: String
    let color: Color
}

struct StartView: View {
    @EnvironmentObject var viewModel: GameViewModel
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.20, green: 0.33, blue: 0.40),
                        Color(red: 0.10, green: 0.22, blue: 0.26)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 14) {
                    Spacer().frame(height: 90)
                    
                    Text("NutriBuddy")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text("Make smart food choices")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(.white.opacity(0.9))
                    
                    Spacer()
                    
                    Button {
                        viewModel.start(in: geo.size)
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: "play.fill")
                            Text("Start Game")
                                .font(.system(size: 20, weight: .semibold))
                                .accessibilityLabel("Press this button to start the game")
                        }
                        .foregroundStyle(.white)
                        .padding(.vertical, 14)
                        .padding(.horizontal, 26)
                        .background(.white.opacity(0.18))
                        .clipShape(Capsule())
                    }
                    
                    Spacer().frame(height: 450)
                }
                .padding(.horizontal, 24)
                
                CharacterCallout(
                    imageName: "buddy",
                    lines: [
                        CalloutLine(
                            systemName: "hand.point.up.left.fill",
                            text: "Tap 1 of 3 foods.",
                            color: .yellow
                        ),
                        CalloutLine(
                            systemName: "chart.line.uptrend.xyaxis",
                            text: "Health meter increases when you choose healthy food.",
                            color: .green
                        ),
                        CalloutLine(
                            systemName: "exclamationmark.triangle.fill",
                            text: "Health meter drops when you choose treats too often.",
                            color: .orange
                        ),
                        CalloutLine(
                            systemName: "flag.checkered",
                            text: "Reach 10 points before turns run out.",
                            color: .mint
                        )
                    ]
                )
                .padding(.bottom, 26)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)

            }
        }
    }
}

struct CharacterCallout: View {
    let imageName: String
    
    
    let lines: [CalloutLine]
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 14) {
            
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 260)
            
            bubble
                .frame(maxWidth: 360)
                .offset(x: -20, y: -120)
        }
    }
    
    private var bubble: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(lines.indices, id: \.self) { index in
                let item = lines[index]
                
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: item.systemName)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(item.color)
                    
                    Text(item.text)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.95))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(.leading, 15)
        .padding(16)
        .background(
            SpeechBubbleShape(cornerRadius: 18, tailSize: 14)
                .fill(.white.opacity(0.18))
        )
        .overlay(
            SpeechBubbleShape(cornerRadius: 18, tailSize: 14)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        )
    }
}



struct SpeechBubbleShape: Shape {
    var cornerRadius: CGFloat = 18
    var tailSize: CGFloat = 14
    
    func path(in rect: CGRect) -> Path {
        var p = Path()
        
        let tailInset = tailSize + 6
        let bubbleRect = CGRect(
            x: rect.minX + tailInset,
            y: rect.minY,
            width: rect.width - tailInset,
            height: rect.height
        )
        
        p.addPath(Path(roundedRect: bubbleRect, cornerRadius: cornerRadius))
        
        let tip = CGPoint(x: rect.minX + 6, y: rect.midY + 18)
        let baseTop = CGPoint(x: bubbleRect.minX, y: rect.midY + 6)
        let baseBottom = CGPoint(x: bubbleRect.minX, y: rect.midY + 26)
        
        p.move(to: baseTop)
        p.addLine(to: tip)
        p.addLine(to: baseBottom)
        p.closeSubpath()
        
        return p
    }
}

