//
//  AttachmentView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct AttachmentView: View {
    
    var namespace: Namespace.ID
    var id: String
    
    var body: some View {
        Image(.test)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .matchedGeometryEffect(id: id, in: namespace)
            .frame(width: 100, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    @Namespace var animationNamespace
    AttachmentView(namespace: animationNamespace, id: "")
}
