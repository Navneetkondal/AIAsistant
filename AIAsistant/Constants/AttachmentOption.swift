//
//  ¸.swift
//  AIAsistant
//
//  Created by Navneet on 11/06/26.
//

import Foundation

enum AttachmentOption: String, CaseIterable, Identifiable {
    case photo
    case camera
    case document
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
            case .photo:
                return "Photos"
            case .camera:
                return "Camera"
            case .document:
                return "Document"
        }
    }
    
    var icon: String {
        switch self {
            case .photo:
                return "photo"
            case .camera:
                return "camera"
            case .document:
                return "doc"
        }
    }
}
