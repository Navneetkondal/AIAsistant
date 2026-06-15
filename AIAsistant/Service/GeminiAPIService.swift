//
//  GeminiService.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import Foundation

protocol GeminiServiceProtocol {
    func generateResponse(prompt: [Content]) async throws -> String
    func generateResponse(request: URLRequest?, requestBody: GeminiRequest) async throws -> String
}

final class GeminiAPIService: GeminiServiceProtocol {
    
    func generateResponse(prompt:  [Content]) async throws -> String {
        let urlString = String(format: APIConstants.baseURL, APIConstants.apiKey)
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        let requestBody = GeminiRequest(contents: prompt)
       return try await generateResponse(request: URLRequest(url: url), requestBody: requestBody)
    }
    
    func generateResponse(request: URLRequest?, requestBody: GeminiRequest) async throws -> String {
        guard var request = request else{
            throw URLError(.badURL)
        }
        request.httpMethod = "POST"
        request.setValue(APIConstants.contentType,forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(requestBody)
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        
        let geminiResponse = try JSONDecoder().decode(GeminiResponse.self,from: data)
        return geminiResponse.candidates.first?.content.parts.first?.text ?? ""
    }
}


