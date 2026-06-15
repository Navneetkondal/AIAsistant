//
//  AIAsistantApp.swift
//  AIAsistant
//
//  Created by Navneet on 07/06/26.
//

import SwiftUI
import SwiftData

@main
struct AIAsistantApp: App {
    
    private let modelContainer: ModelContainer
    @State private var appContainer: AppContainerVM
    
    init() {
        do {
            modelContainer = try ModelContainer(for: ChatSession.self,ChatMessage.self)
            _appContainer = State(initialValue: AppContainerVM(modelContext: modelContainer.mainContext))
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            RouterView(routes: $appContainer.router.stack) {
                ChatView(viewModel: ChatViewModel(session: ChatSession(title: "New Chat"),
                        repository: appContainer.chatRepository))
            }
            .environment(appContainer)
        }
        .modelContainer(modelContainer)
    }
}
