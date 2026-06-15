//
//  DependencyContainer.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//
import SwiftData
protocol DependencyContainerProtocol {
    
    var geminiService: GeminiServiceProtocol { get }
    
    var aiRepository: AIRepositoryProtocol { get }
    
    var swiftDataService: SwiftDataServiceProtocol { get }
    
    var chatRepository: ChatRepositoryProtocol { get }
}

final class DependencyContainer: DependencyContainerProtocol {
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    lazy var geminiService: GeminiServiceProtocol = {
        GeminiAPIService()
    }()
    
    lazy var aiRepository: AIRepositoryProtocol = {
        AIRepository(service: geminiService)
    }()
    
    lazy var swiftDataService: SwiftDataServiceProtocol = {
        SwiftDataService(context: modelContext)
    }()
    
    lazy var chatRepository: ChatRepositoryProtocol = {
        ChatRepository(aiRepository: aiRepository, storage: swiftDataService)
    }()
}
