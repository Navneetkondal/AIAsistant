//
//  Date+Extension.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//

import Foundation
extension Date {
    
    var formattedTime: String {
        formatted(date: .abbreviated,time: .shortened)
    }
}
