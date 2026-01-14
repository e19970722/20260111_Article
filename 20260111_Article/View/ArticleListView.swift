//
//  ArticleListView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleListView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    
    var body: some View {
        LazyVStack {
            ForEach(articleVM.articles, id: \.self) { article in
                ArticleCellView(id: article)
                    .environmentObject(articleVM)
            }
        }
    }
}

#Preview {
    ArticleListView()
        .environmentObject(ArticleViewModel())
}
