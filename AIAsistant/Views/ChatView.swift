//
//  ContentView.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import SwiftUI
import SwiftData

struct ChatView: View {
    
    @State private var viewModel: ChatViewModel
    @State private var showHistory = false
    @Environment(AppContainerVM.self) private var appContainer
    
    init(viewModel: ChatViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.messages) { message in
                            MessageRow(message: message)
                                .id(message.id)
                        }
                        if viewModel.state == .loading {
                            ThinkingView()
                                .id("thinkingView")
                        }
                    }
                    .padding(.vertical)
                }
                .onChange(of: viewModel.messages.count) { _, _ in
                    guard let last = viewModel.messages.last else { return }
                    withAnimation {
                        proxy.scrollTo(last.id, anchor: .bottom)
                    }
                }
                .onChange(of: viewModel.state) { _, new in
                    if new == .loading{
                        withAnimation {
                            proxy.scrollTo("thinkingView", anchor: .bottom)
                        }
                    }
                }
            }
            Divider()
            inputView
        }
        .navigationTitle(viewModel.session?.title ?? "New Chat")
        .onAppear(){
            viewModel.checkApiKey()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    showHistory = true
                    //appContainer.router.navigate(to: .history(viewModel.sessions, updateSession, startNewChat))
                } label: {
                    Label("History",systemImage: ImageNames.sideBar)
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.deleteChat()
                } label: {
                    Label("Delete",systemImage: ImageNames.delete)
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.startNewChat()
                } label: {
                    Label("New Chat",systemImage: ImageNames.edit)
                }
            }
        }
        .sheet(isPresented: $showHistory) {
            ChatHistoryView(sessions: viewModel.sessions, onSelect: updateSession, onNewChat: startNewChat)
        }
        .alert("Error",isPresented: .constant(errorMessage != nil)) {
            Button("OK") {}
        } message: {
            Text(errorMessage ?? "")
        }
    }
    
    private var errorMessage: String? {
        if case let .error(message) = viewModel.state {
            return message
        }
        return nil
    }
    
    private func handleSelection(_ option: AttachmentOption) {
        switch option {
            case .photo:
                print("Open Photo Picker")
            case .camera:
                print("Open Camera")
            case .document:
                print("Open Document Picker")
        }
    }
    
    func updateSession(_ session: ChatSession){
        viewModel.updateSession(session)
    }
    
    func startNewChat(){
        viewModel.startNewChat()
    }
}

extension ChatView{
    private var inputView: some View {
        HStack {
            Menu {
                ForEach(AttachmentOption.allCases) { option in
                    Button {
                        handleSelection(option)
                    } label: {
                        Label(option.title,systemImage: option.icon)
                    }
                }
            } label: {
                Image(systemName: ImageNames.add)
                    .font(.headline)
                    .frame(width: 36, height: 36)
                    .background(
                        .gray.opacity(0.15)
                    )
                    .clipShape(Circle())
            }
            
            TextField("Ask anything...",text: $viewModel.messageText,axis: .vertical)
                .textFieldStyle(.roundedBorder)
            Button {
                Task {
                    await viewModel.sendMessage()
                }
            } label: {
                Image(systemName:ImageNames.send)
            }
            .disabled(viewModel.messageText.isBlank || viewModel.state == .loading)
        }
        .padding()
    }
}


