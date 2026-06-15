//
//  ChatSession.swift
//  AIAsistant
//
//  Created by Navneet on 07/06/26.
//

import SwiftData
import Foundation

@Model
final class ChatSession: Identifiable, @unchecked Sendable {
    
    var id: UUID
    var title: String
    var createdAt: Date
    
    @Relationship(deleteRule: .cascade)
    var messages: [ChatMessage]
    
    init(title: String) {
        self.id = UUID()
        self.title = title
        self.createdAt = Date()
        self.messages = []
    }
}
