//
//  HistoryView.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//
import SwiftUI

struct MessageRow: View {
    
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.role == .user {
                Spacer()
            }
            Text(message.text)
                .padding()
                .background((message.role == .user ? Color.blue : Color.gray).opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            if message.role == .assistant {
                Spacer()
            }
        }
        .padding(.horizontal)
    }
}
