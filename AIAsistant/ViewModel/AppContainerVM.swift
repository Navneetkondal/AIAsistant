//
//  AppContainer.swift
//  AIAsistant
//
//  Created by Navneet on 09/06/26.
//
import Observation
import SwiftData
import SwiftUI

@Observable
final class AppContainerVM {
    let chatRepository: ChatRepositoryProtocol
    var router: RouterObject<MainNavigationRoute> = .init()
    
    init(modelContext: ModelContext) {
        let geminiService = GeminiAPIService()
        let aiRepository = AIRepository(service: geminiService)
        let swiftDataService = SwiftDataService(context: modelContext)
        self.chatRepository = ChatRepository(aiRepository: aiRepository,storage: swiftDataService)
    }
}

enum MainNavigationRoute:  Routable, Equatable{
    case dashboard
    case history(_ sessions: [ChatSession], _ onSelect: (ChatSession) -> Void, _ onNewChat: () -> Void)
    
    @ViewBuilder
    var body: some View {
        switch self {
            case .dashboard:
                EmptyView()
                
            case let .history(sessions, onSelect, onNewChat):
                ChatHistoryView(
                    sessions: sessions,
                    onSelect: onSelect,
                    onNewChat: onNewChat
                )
        }
    }
    
    static func ==(lhs: MainNavigationRoute, rhs: MainNavigationRoute) -> Bool {
        switch (lhs, rhs) {
            case (.dashboard, .dashboard):
                return true
            case let (.history(lhsSessions, _, _), .history(rhsSessions, _, _)):
                return lhsSessions == rhsSessions
            default:
                return false
        }
    }
    
    func hash(into hasher: inout Hasher) {
        switch self {
            case .dashboard:
                hasher.combine("dashboard")
                
            case .history(let sessions, _, _):
                hasher.combine("history")
                hasher.combine(sessions.count)
        }
    }
}
