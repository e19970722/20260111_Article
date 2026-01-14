//
//  ArticleViewModel.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import Combine
import Foundation

class ArticleViewModel: ObservableObject {
    @Published var fullScreenID: String? = nil
    
    @Published var isFullScreen: Bool = false

    @Published var articles: [String] = ["1", "2", "3"]
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        addSubscription()
    }
    
    func addSubscription() {
        $fullScreenID
            .sink { [weak self] id in
                guard let self = self else { return }
                if let _ = id {
                    isFullScreen = true
                } else {
                    isFullScreen = false
                }
            }
            .store(in: &cancellables)
    }
}
