//
//  ChatViewModel.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import SwiftData
import SwiftUI

@Observable
@MainActor
final class ChatViewModel {
    
    var messages: [ChatMessage] = []
    var messageText: String = ""
    var state: ChatState = .idle
    
    private let repository: ChatRepositoryProtocol
    var session: ChatSession?
    
    var sessions: [ChatSession] = []

    init(session: ChatSession? = nil,repository: ChatRepositoryProtocol) {
        self.session = session
        self.repository = repository
        loadSession()
        loadMessages()
    }
    
    func checkApiKey() {
        if APIConstants.apiKey.isBlank{
            state = .error("Gemini API Key is not configured")
        }
    }
    
    func loadMessages() {
        do {
            messages = try repository.getMessages(session: session)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
    func loadSession() {
        do {
            sessions = try repository.getChatSessions()
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
    @MainActor
    func sendMessage() async {
        let text = messageText
        guard !text.isBlank else { return }
        messageText = ""
        state = .loading
        let isNewSession = session == nil
        if isNewSession {
            startNewChat()
        }
        let object = (ChatMessage(text: text, role: .user, session: nil))
        messages.append(object)
        do {
            _ = try await repository.sendMessage(text: text,session: session)
            messages = try repository.getMessages(session: session)
            state = .idle
            if isNewSession{
                loadSession()
            }
        } catch {
            state = .error(error.localizedDescription)
            messages.removeLast()
        }
    }
    
    func deleteChat(){
        do{
            try repository.deleteChat(session)
            startNewChat()
            loadSession()
        } catch{
            state = .error(error.localizedDescription)
        }
    }
    
    func updateSession(_ session: ChatSession){
        self.session = session
        self.loadMessages()
    }
    
    func startNewChat(){
        session = ChatSession(title: "New Chat")
        messages = []
    }
}

