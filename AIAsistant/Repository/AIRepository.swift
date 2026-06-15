//
//  GeminiRequest.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

protocol AIRepositoryProtocol {
    func askAI(prompt: [Content]) async throws -> String
}

final class AIRepository: AIRepositoryProtocol {
    
    private let service:GeminiServiceProtocol
    
    init(service: GeminiServiceProtocol) {
        self.service = service
    }
    
    func askAI(prompt: [Content]) async throws -> String {
        try await service.generateResponse(prompt: prompt)
    }
}

