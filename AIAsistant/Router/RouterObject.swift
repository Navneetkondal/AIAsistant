//
//  RouterObject.swift
//  AIAsistant
//
//  Created by Navneet on 09/06/26.
//

import SwiftUI
import Combine
import Observation

@Observable
class RouterObject<Routes: Routable>: Router {
    
    typealias Destination = Routes
    
    var stack: [Routes] = []
    
    init(_ stack: [Routes] = []) where Routes : Routable{
        self.stack = stack
    }
}
