//
//  AttachmentViewModel.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/16.
//

import Foundation

class AttachmentViewModel: ObservableObject {
    
    @Published var selectedID: String? = nil
    @Published var attachments: [AttachmentImage] = []
}
