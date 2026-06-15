//
//  ChatState.swift
//  AIAsistant
//
//  Created by Navneet on 11/06/26.
//

enum ChatState: Equatable {
    case idle
    case loading
    case error(String)
    
    static func == (lhs: ChatState, rhs: ChatState) -> Bool {
        switch (lhs, rhs) {
            case (.idle, .idle): return true
            case (.loading, .loading): return true
            case (.error(let lhsText), .error(let rhsText)): return lhsText == rhsText
            default: return false
        }
    }
}
