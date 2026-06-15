//
//  DashboardTabView.swift
//  AIAsistant
//
//  Created by Navneet on 07/06/26.
//
import SwiftUI

struct ThinkingView: View {
    
    @State private var dotCount = 1
    @State private var currentMessage = "Thinking"
    
    private let messages = [
        "Thinking",
        "Analyzing your request",
        "Searching for information",
        "Generating response",
        "Almost there"
    ]
    
    var body: some View {
        HStack(spacing: 8) {
            ProgressView()
            Text("\(currentMessage)\(String(repeating: ".", count: dotCount))")
                .font(.caption)
                .monospaced()
            Spacer()
        }
        .padding(.horizontal)
        .task {
            await animateThinking()
        }
    }
    
    private func animateThinking() async {
        var elapsedSeconds = 0
        while !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(500))
            dotCount = dotCount == 3 ? 1 : dotCount + 1
            elapsedSeconds += 1
            switch elapsedSeconds {
                case 4:
                    currentMessage = messages[1]
                case 8:
                    currentMessage = messages[2]
                case 12:
                    currentMessage = messages[3]
                case 16:
                    currentMessage = messages[4]
                default:
                    break
            }
        }
    }
}
//struct ThinkingView: View {
//    
//    @State private var dotCount = 1
//    
//    var body: some View {
//        HStack(spacing: 8) {
//            ProgressView()
//            Text("Thinking\(String(repeating: ".", count: dotCount))")
//                .font(.caption)
//                .monospaced()
//            
//            Spacer()
//        }
//        .padding(.horizontal)
//        .task {
//            while true {
//                try? await Task.sleep(for: .milliseconds(500))
//                dotCount = dotCount == 5 ? 1 : dotCount + 1
//            }
//        }
//    }
//}
