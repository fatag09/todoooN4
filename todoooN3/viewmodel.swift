//
//  viewmodel.swift
//  todoooN3
//
//  Created by Egor on 24.05.2026.
//
import SwiftUI

import Foundation
import Combine
class Todoviewmodel: ObservableObject {
    
   @Published var todos: [Todoitem] = [Todoitem(name: "do something")]
    
    func add(name: String) {
        let newTodo = Todoitem(name: name)
        todos.append(newTodo)
    }
    
    func completeTodo(todo: Todoitem) {
        guard let index = todos.firstIndex(of: todo) else { return }
        todos[index].isCompleted.toggle()
    }

    func delete(index: IndexSet) {
        todos.remove(atOffsets: index)
        }
    }


