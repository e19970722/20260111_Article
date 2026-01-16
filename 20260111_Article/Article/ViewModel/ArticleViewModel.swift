//
//  ArticleViewModel.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import Combine
import Foundation

struct Article: Hashable {
    var id: String = UUID().uuidString
    let title: String
    let attachments: [AttachmentImage]
}

class ArticleViewModel: ObservableObject {
    
    @Published var isFullScreen: Bool = false

    @Published var articles: [Article] = []
    
    private var attachments: [AttachmentImage] = [
        AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/237/200/300.jpg?hmac=TmmQSbShHz9CdQm0NkEjx1Dyh_Y984R9LpNrpvH2D_U")!),
        AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/1/200/300.jpg?hmac=jH5bDkLr6Tgy3oAg5khKCHeunZMHq0ehBZr6vGifPLY")!),
        AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/13/2500/1667.jpg?hmac=SoX9UoHhN8HyklRA4A3vcCWJMVtiBXUg0W4ljWTor7s")!),
        AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/17/2500/1667.jpg?hmac=HD-JrnNUZjFiP2UZQvWcKrgLoC_pc_ouUSWv8kHsJJY")!),
        AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/21/3008/2008.jpg?hmac=T8DSVNvP-QldCew7WD4jj_S3mWwxZPqdF0CNPksSko4")!),
    ]
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        self.articles = [
            Article(title: "1", attachments: attachments),
//            Article(title: "2", attachments: attachments),
//            Article(title: "3", attachments: attachments)
        ]
    }
}
