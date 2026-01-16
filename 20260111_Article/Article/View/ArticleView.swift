//
//  ArticleView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleView: View {
    
    @StateObject private var articleVM: ArticleViewModel
    @StateObject private var attachVM: AttachmentViewModel
    @Namespace private var animationNamespace
    
    init() {
        _articleVM = StateObject(wrappedValue: ArticleViewModel())
        _attachVM = StateObject(wrappedValue: AttachmentViewModel())
    }
    
    var body: some View {
        ZStack {
            ArticleListView(namespace: animationNamespace)
                .environmentObject(articleVM)
                .environmentObject(attachVM)
            
            if articleVM.isFullScreen {
                AttachmentFullScreenView(
                    isFullScreen: $articleVM.isFullScreen,
                    namespace: animationNamespace
                )
                .environmentObject(attachVM)
            }
        }
    }
}

#Preview {
    ArticleView()
}

extension ArticleView {
    
}
