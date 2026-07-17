import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    
    var body: some View {
        Group {
            if viewModel.phase == .ready {
                StartView()
            } else {
                GameView()
            }
        }
        .environmentObject(viewModel)
    }
}
