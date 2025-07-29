import SwiftUI

class AppState: ObservableObject {
    @AppStorage("hasCreatedAvatar") var hasCreatedAvatar = false
    @AppStorage("hasSeenTutorial") var hasSeenTutorial = false
    
    @Published var showingTutorial = false
    @Published var showingAvatarCreation = false
    
    func checkFirstLaunch() {
        if !hasCreatedAvatar {
            showingAvatarCreation = true
        }
    }
    
    func openTutorial() {
        showingTutorial = true
    }
}
