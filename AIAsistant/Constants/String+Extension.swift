//
//  String+Extension.swift
//  AIAsistant
//
//  Created by Navneet on 10/06/26.
//

import Foundation

extension String {
    
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var isBlank: Bool {
        trimmed.isEmpty
    }
}
