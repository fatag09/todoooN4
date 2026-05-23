//
//  Todoitem.swift
//  todoooN3
//
//  Created by Egor on 24.05.2026.
//

import Foundation

struct Todoitem: Identifiable, Equatable {
    var name: String
    var isCompleted: Bool = false
    var id = UUID()
}
