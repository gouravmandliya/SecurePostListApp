//
//  ListView.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

struct PostListView: View {
    
    @StateObject private var viewModel = PostListViewModel()
    
    @EnvironmentObject var navigator: AppNavigator
    
    var body: some View {
        content
            .navigationTitle(AppConstants.Navigation.postListTitle)
            .task {
                await viewModel.loadPosts()
            }
            
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView(AppConstants.Progress.loadingMessage)
        case .loaded(let posts):
            List(posts) { post in
                PostRowView(post: post)
                    .onTapGesture {
                        navigator.push(.posts(.detail(postId: post.id)))
                    }
            }
        case .failed(let error):
            FailureContainer()
                .alert(item: .constant((error as? AppError)?.alertItem)) { alert in
                    Alert(
                        title: Text(alert.title),
                        message: Text(alert.message),
                        primaryButton: .cancel(),
                        secondaryButton: .default(Text(AppConstants.Alert.Buttons.retry), action: {
                            Task {
                                await viewModel.loadPosts()
                            }
                        })
                    )
                }
        }
    }
}
