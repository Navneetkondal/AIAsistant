//
//  GeminiRequest.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

struct GeminiRequest: Codable {
    let contents: [Content]
}

struct Content: Codable {
    let role: MessageRole
    let parts: [Part]
}

struct Part: Codable {
    let text: String
}

struct GeminiResponse: Codable {
    let candidates: [Candidate]
}

struct Candidate: Codable {
    let content: Content
}

