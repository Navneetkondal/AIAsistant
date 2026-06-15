//
//  RouterView.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//
import SwiftUI

struct RouterView<Root: View, Routes: Routable> : View{
    
    @Binding var routes: [Routes]
    
    let root: () -> Root
    
    init(routes: Binding<[Routes]>, root: @escaping () -> Root)  where Routes : Routable {
        self._routes = routes
        self.root = root
    }
    
    var body: some View {
        NavigationStack(path: $routes) {
            root()
                .navigationDestination(for: Routes.self) { view in
                    view
                }
        }
    }
}
