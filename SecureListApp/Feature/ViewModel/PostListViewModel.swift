//
//  PostListViewModel.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import Combine

final class PostListViewModel: ObservableObject {

    @Published private(set) var state: LoadingState<[Post]> = .idle
    private let service: PostServiceProtocol

    init(service: PostServiceProtocol = PostService()) {
        self.service = service
    }

    func loadPosts() async {
        guard NetworkMonitor.shared.status == .connected else {
            state = .failed(AppError.network(.noNetwork))
            return
        }
        
        state = .loading
        do {
            let posts = try await service.fetchPosts()
            state = .loaded(posts)
        } catch let error {
            state = .failed(error)
        }
    }
}
