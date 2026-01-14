//
//  DetailsView.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

struct PostDetailView: View {

    let postId: Int
    let navigator: AppNavigator

    @StateObject private var viewModel = PostDetailViewModel()

    var body: some View {
        content
            .task {
                await viewModel.loadPost(id: postId)
            }
            .navigationBarBackButtonHidden()
            .toolbar {
                Button("Back") {
                    navigator.pop()
                }
            }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {

        case .idle, .loading:
            ProgressView("Post loading...")

        case .loaded(let post):
            VStack(alignment: .leading, spacing: 12) {
                Text("Details:").font(.headline)
                Text(post.body)
            }
            .padding()

        case .failed(let message):
            Text(message)
        }
    }
}
