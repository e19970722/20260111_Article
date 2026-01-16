//
//  AttachmentModel.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/16.
//

import Foundation

struct AttachmentImage: Codable, Hashable {
    var id: String
    var isLoading: Bool
    var isVideo: Bool
    var videoDuration: String?
    /// 使用者從媒體庫選擇媒體，暫存的URL
    var tempURL: URL?
    /// 取得貼文、留言中的媒體，來自Server回覆
    var serverURL: URL?
    
    init(id: String = UUID().uuidString,
         isLoading: Bool = false,
         isVideo: Bool = false,
         videoDuration: String? = nil,
         tempURL: URL? = nil,
         serverURL: URL? = nil) {
        self.id = id
        self.isLoading = isLoading
        self.isVideo = isVideo
        self.videoDuration = videoDuration
        self.tempURL = tempURL
        self.serverURL = serverURL
    }
}
