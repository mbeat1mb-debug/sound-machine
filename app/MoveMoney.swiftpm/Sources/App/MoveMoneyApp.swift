import SwiftUI

@main
struct MoveMoneyApp: App {
    @State private var model = MoveModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
        }
    }
}

struct RootView: View {
    @Environment(MoveModel.self) private var model

    var body: some View {
        if model.setup == nil {
            OnboardingView()
        } else {
            NavigationStack { HomeView() }
        }
    }
}
