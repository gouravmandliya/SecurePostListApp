//
//  DetailsView.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

struct PostDetailView: View {

    let postId: Int
    @EnvironmentObject var navigator: AppNavigator

    @State private var alert: AlertItem?
    @StateObject private var viewModel = PostDetailViewModel()
    
    var body: some View {
        content
            .task {
                await viewModel.loadPost(id: postId)
            }
            .navigationTitle(AppConstants.Navigation.postDetailTitle)
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
            
        case .idle, .loading:
            ProgressView(AppConstants.Progress.loadingMessage)
            
        case .loaded(let post):
            VStack(alignment: .leading, spacing: 12) {
                Text(post.body)
            }
            .padding()
            
        case .failed(let error):
            FailureContainer()
                .alert(item: .constant((error as? AppError)?.alertItem)) { alert in
                    Alert(
                        title: Text(alert.title),
                        message: Text(alert.message),
                        primaryButton: .cancel(),
                        secondaryButton: .default(Text(AppConstants.Alert.Buttons.retry), action: {
                            Task {
                                await viewModel.loadPost(id: postId)
                            }
                        })
                    )
                }
        }
    }
}
