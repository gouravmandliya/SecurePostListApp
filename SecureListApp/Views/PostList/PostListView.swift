//
//  ListView.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

struct PostListView: View {

    @StateObject private var viewModel = PostListViewModel()
    let navigator: AppNavigator

    var body: some View {
        content
            .navigationTitle("Posts")
            .task {
                await viewModel.loadPosts()
            }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Posts loading...")
        case .loaded(let posts):
            List(posts) { post in
                PostRowView(post: post)
                    .onTapGesture {
                        navigator.push(.posts(.detail(postId: post.id)))
                    }
            }
        case .failed(let message):
            Text(message)
        }
    }
}
