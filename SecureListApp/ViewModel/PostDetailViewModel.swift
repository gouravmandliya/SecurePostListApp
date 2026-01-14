//
//  PostDetailViewModel.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//
import Combine

final class PostDetailViewModel: ObservableObject {

    @Published private(set) var state: LoadingState<Post> = .idle
    
    private let service: PostFetching
    private let networkMonitor: NetworkMonitoring

    init(service: PostFetching = PostService(), networkMonitor: NetworkMonitoring = NetworkMonitor()) {
        self.service = service
        self.networkMonitor = networkMonitor
        self.networkMonitor.startMonitoring()
    }

    func loadPost(id: Int) async {
        guard networkMonitor.status == .connected else {
            state = .failed("No internet connection")
            return
        }
        state = .loading
        do {
            let post = try await service.fetchPost(id: id)
            state = .loaded(post)
        } catch {
            state = .failed("Unable to load post")
        }
    }
    
    deinit {
        networkMonitor.stopMonitoring()
    }
}
