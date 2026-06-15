//
//  ChatMessage.swift
//  AIAsistant
//
//  Created by Navneet on 07/06/26.
//

import SwiftData
import Foundation

@Model
final class ChatMessage : Identifiable, @unchecked Sendable {
    
    var id: UUID
    var text: String
    var role: MessageRole
    var createdAt: Date
    
    var session: ChatSession?
    
    init(text: String,role: MessageRole,session: ChatSession?){
        self.id = UUID()
        self.text = text
        self.role = role
        self.createdAt = Date()
        self.session = session
    }
}
