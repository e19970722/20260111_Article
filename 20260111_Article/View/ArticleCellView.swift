//
//  ArticleCellView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleCellView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    
    var body: some View {
        AttachmentView(isFullScreen: $articleVM.isFullScreen)
    }
}

#Preview {
    ArticleCellView()
        .environmentObject(ArticleViewModel())
}
