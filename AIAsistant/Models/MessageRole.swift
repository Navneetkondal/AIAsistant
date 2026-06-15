//
//  MessageRole.swift
//  AIAsistant
//
//  Created by Navneet on 11/06/26.
//

import Foundation

enum MessageRole: String, Codable {
    case user
    case assistant = "model"
    
    var displayName: String {
        switch self {
            case .user:
                return "User"
            case .assistant:
                return "Assistant"
        }
    }
}
