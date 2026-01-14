//
//  PostListViewModel.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import Combine

final class PostListViewModel: ObservableObject {

    @Published private(set) var state: LoadingState<[Post]> = .idle
    
    private let service: PostFetching
    private let networkMonitor: NetworkMonitoring

    init(service: PostFetching = PostService(), networkMonitor: NetworkMonitoring = NetworkMonitor()) {
        self.service = service
        self.networkMonitor = networkMonitor
        self.networkMonitor.startMonitoring()
    }

    func loadPosts() async {
        guard networkMonitor.status == .connected else {
            state = .failed("No internet connection")
            return
        }
        state = .loading
        do {
            let posts = try await service.fetchPosts()
            state = .loaded(posts)
        } catch {
            state = .failed("Unable to load posts")
        }
    }
    
    deinit {
        networkMonitor.stopMonitoring()
    }
}
