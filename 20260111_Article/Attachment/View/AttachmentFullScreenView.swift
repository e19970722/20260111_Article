//
//  AttachmentFullScreenView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

import Kingfisher

struct AttachmentFullScreenView: View {
    @EnvironmentObject private var attachVM: AttachmentViewModel
    
    @Binding var isFullScreen: Bool
    
    var namespace: Namespace.ID
    
    @State var showActionBtns: Bool = true
    @State var offset: CGSize = .zero
    @State var opacityAmount: CGFloat = 1.0
    @State var currentAmount: CGFloat = 0
    @State var isDragging: Bool = false
    
    var dismissThreshold: CGFloat = 80.0
    
    var body: some View {
        ZStack {
            Color.black
                .opacity(opacityAmount)
            
            TabView(selection: $attachVM.selectedID) {
                ForEach(attachVM.attachments, id: \.id) { attachment in
                    imageView(attachment: attachment)
                        .tag(attachment.id)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .ignoresSafeArea()
        .simultaneousGesture(dragGesture)
        .simultaneousGesture(singleTapGesture)
        .overlay(alignment: .topLeading) {
            if showActionBtns {
                actionBtnsView
            }
        }
    }
}

#Preview {
    @Namespace var animationNamespace
    AttachmentFullScreenView(isFullScreen: .constant(true), namespace: animationNamespace)
}

extension AttachmentFullScreenView {
    private var actionBtnsView: some View {
        Button {
            dismiss()

        } label: {
            Image(systemName: "x.circle")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 28, height: 28)
        }
        .padding(.all, 8)
    }
    
    @ViewBuilder
    private func imageView(attachment: AttachmentImage) -> some View {
        if let url = attachment.serverURL {
            KFImage(url)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .matchedGeometryEffect(id: attachment.id, in: namespace)
                .clipShape(.rect(cornerRadius: isDragging ? 16.0 : 0.0))
                .offset(offset)
                .scaleEffect(1 + currentAmount)
                .gesture(
                    MagnificationGesture()
                        .onChanged { value in
                            currentAmount = value - 1
                        }
                        .onEnded { value in
                            withAnimation(.spring) {
                                currentAmount = 0

                            }
                        }
                )
        }
    }
    
    private var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                isDragging = true
                showActionBtns = false

                withAnimation(.spring()) {
                    offset = value.translation
                    let distance = abs(value.translation.height)
                    opacityAmount = max(0.1, 1 - distance / 300)
                }
            }
            .onEnded { value in
                isDragging = false
                showActionBtns = true

                let distance = abs(value.translation.height)
                if distance > dismissThreshold {
                    dismiss()
                }
                
                withAnimation(.spring()) {
                    offset = .zero
                    opacityAmount = 1.0
                }
            }
    }
    
    private var singleTapGesture: some Gesture {
        TapGesture()
            .onEnded { _ in
                showActionBtns.toggle()
            }
    }
    
    private func dismiss() {
        withAnimation(.easeInOut)
        {
            isFullScreen = false
        }
    }
}
