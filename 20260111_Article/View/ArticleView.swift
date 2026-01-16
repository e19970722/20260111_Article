//
//  ArticleView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleView: View {
    
    @StateObject private var articleVM: ArticleViewModel
    
    init() {
        _articleVM = StateObject(wrappedValue: ArticleViewModel())
    }
    
    var body: some View {
        ZStack {
            ArticleListView()
                .environmentObject(articleVM)
            
            if articleVM.isFullScreen && articleVM.fullScreenID != nil {
                AttachmentFullScreenView(isFullScreen: $articleVM.isFullScreen)
                    .environmentObject(articleVM)
            }
        }
    }
}

#Preview {
    ArticleView()
}

extension ArticleView {
    
}
