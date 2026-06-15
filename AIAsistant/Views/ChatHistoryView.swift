//
//  ChatHistoryView.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import SwiftUI
import SwiftData

struct ChatHistoryView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    let sessions: [ChatSession]
    let onSelect: (ChatSession) -> Void
    let onNewChat: () -> Void
    
    var body: some View {
        NavigationStack {
            List {
                Section("Chats") {
                    ForEach(sessions) { session in
                        Button {
                            onSelect(session)
                            dismiss()
                        } label: {
                            VStack(alignment: .leading,spacing: 4) {
                                Text(session.title)
                                    .font(.headline)
                                Text(session.createdAt.formattedTime)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .navigationTitle("History")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        onNewChat()
                        dismiss()
                    } label: {
                        Label("New Chat",systemImage:"square.and.pencil")
                    }
                }
            }
        }
    }
}
