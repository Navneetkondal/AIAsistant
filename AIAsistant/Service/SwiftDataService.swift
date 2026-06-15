//
//  GeminiResponse.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import SwiftData
import Foundation

protocol SwiftDataServiceProtocol {
    // Message
    func saveMessage(_ message: ChatMessage) throws
    
    func fetchMessages(session: ChatSession) throws -> [ChatMessage]
    
    func deleteMessage(_ message: ChatMessage) throws
    
    // Session
    func saveSession(_ session: ChatSession) throws
    
    func fetchSessions() throws -> [ChatSession]
    
    func deleteSession(_ session: ChatSession) throws
}

final class SwiftDataService: SwiftDataServiceProtocol {
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func saveSession(_ session: ChatSession) throws {
        context.insert(session)
        try context.save()
    }
    
    func fetchSessions()throws -> [ChatSession] {
        let descriptor = FetchDescriptor<ChatSession>(
            sortBy: [
                SortDescriptor(
                    \.createdAt,
                     order: .reverse
                )
            ]
        )
        return try context.fetch(descriptor)
    }
    
    func deleteSession(_ session: ChatSession) throws {
        context.delete(session)
        try context.save()
    }
    
    func saveMessage(_ message: ChatMessage) throws {
        context.insert(message)
        if let session = message.session {
            if !session.messages.contains(where: { $0.id == message.id }) {
                session.messages.append(message)
            }
        }
        try context.save()
    }
    
    func fetchMessages(session: ChatSession) throws -> [ChatMessage] {
        session.messages.sorted {$0.createdAt < $1.createdAt}
    }
    
    func deleteMessage(_ message: ChatMessage) throws {
        context.delete(message)
        try context.save()
    }
}
