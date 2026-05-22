//
//  PostDetailViewModel.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import Combine

final class PostDetailViewModel: ObservableObject {

    @Published private(set) var state: LoadingState<Post> = .idle
    private let service: PostServiceProtocol

    init(service: PostServiceProtocol = PostService()) {
        self.service = service
    }

    func loadPost(id: Int) async {
        guard NetworkMonitor.shared.status == .connected else {
            state = .failed(AppError.network(.noNetwork))
            return
        }
        
        state = .loading
        do {
            let post = try await service.fetchPost(id: id)
            state = .loaded(post)
        } catch let error {
            state = .failed(error)
        }
    }
}
