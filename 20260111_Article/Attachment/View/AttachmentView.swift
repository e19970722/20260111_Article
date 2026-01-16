//
//  AttachmentView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

import Kingfisher

struct AttachmentView: View {
    
    var namespace: Namespace.ID
    var attachment: AttachmentImage
    
    var body: some View {
        KFImage(attachment.serverURL)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .matchedGeometryEffect(id: attachment.id, in: namespace)
            .frame(width: 100, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    @Namespace var animationNamespace
    AttachmentView(namespace: animationNamespace,
                   attachment: AttachmentImage(serverURL: URL(string: "https://fastly.picsum.photos/id/237/200/300.jpg?hmac=TmmQSbShHz9CdQm0NkEjx1Dyh_Y984R9LpNrpvH2D_U")!))
}
