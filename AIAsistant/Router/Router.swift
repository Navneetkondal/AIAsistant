//
//  Route.swift
//  AIAsistant
//
//  Created by Navneet on 08/06/26.
//
import SwiftUI

protocol Router: AnyObject {
    associatedtype path: Routable
    var stack: [path] { get set }
    func navigate(to route: path)
    func popToRoot()
    func pop()
}

extension Router{
    func navigate(to route: path){
        stack.append(route)
    }
    func popToRoot(){
        stack = []
    }
    func pop(){
        stack.removeLast()
    }
}
