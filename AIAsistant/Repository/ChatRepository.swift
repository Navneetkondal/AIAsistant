//
//  ChatRepository.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import Foundation

protocol ChatRepositoryProtocol {
    
    func createSession(title: String) throws -> ChatSession
    func getChatSessions() throws -> [ChatSession]
    func deleteChat(_ session: ChatSession?) throws
    func getMessages(session: ChatSession?) throws -> [ChatMessage]
    func sendMessage(text: String,session: ChatSession?) async throws -> ChatMessage
}


final class ChatRepository: ChatRepositoryProtocol {
    
    private let aiRepository: AIRepositoryProtocol
    
    private let storage: SwiftDataServiceProtocol
    
    init(aiRepository: AIRepositoryProtocol, storage: SwiftDataServiceProtocol) {
        self.aiRepository = aiRepository
        self.storage = storage
    }

    func createSession(title: String = "New Chat") throws -> ChatSession {
        let session = ChatSession(title: title)
        try storage.saveSession(session)
        return session
    }
    
    func getChatSessions()throws -> [ChatSession] {
        try storage.fetchSessions()
    }
    
    func deleteChat(_ session: ChatSession?) throws {
        guard let session else {
            throw ChatError.invalidSession
        }
        return try storage.deleteSession(session)
    }
    
    func getMessages(session: ChatSession?) throws -> [ChatMessage] {
        guard let session else {
            throw ChatError.invalidSession
        }
        return try storage.fetchMessages(session: session)
    }
    
    func sendMessage(text: String,session: ChatSession?) async throws -> ChatMessage {
        guard let session else {
            throw ChatError.invalidSession
        }
        let userMessage = ChatMessage(text: text,role: .user,session: session)
        try storage.saveMessage(userMessage)
//        let history = try storage.fetchMessages(session: session)
//        let promptHistory = history.map { Content(role: $0.role,parts: [Part(text: $0.text)] )}
        let prompt = [Content(role: .user, parts: [Part(text: text)])]
        let response = try await aiRepository.askAI(prompt: prompt)
        let assistantMessage = ChatMessage(text: response,role: .assistant,session: session)
        try storage.saveMessage(assistantMessage)
        return assistantMessage
    }
}

enum ChatError: Error, LocalizedError {
    
    case invalidSession
    
    var errorDescription: String? {
        switch self {
            case .invalidSession:
                return "Unable to initiate/load session. Please try again."
        }
    }
}
