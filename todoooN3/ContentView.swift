//
//  ContentView.swift
//  todoooN3
//
//  Created by Egor on 24.05.2026.
//

import SwiftUI

struct ContentView: View {

    @StateObject var viewModel = Todoviewmodel()
    @State var name = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                TextField("", text: $name, prompt: Text("Введи задачу").foregroundColor(.gray))
                    .onSubmit {
                        viewModel.add(name: name)
                        name = ""
                    }
                    .padding(.horizontal, 15)
                    .padding(.vertical, 15)
                    .background(Color.black)
                    .cornerRadius(15)
                    .foregroundColor(.white)
                    .padding(.horizontal)

                List {
                    ForEach(viewModel.todos) { todo in
                        HStack {
                            Text(todo.name)
                            Spacer()
                            Button {
                                viewModel.completeTodo(todo: todo)
                            } label: {
                                Image(systemName: todo.isCompleted ? "checkmark.square" : "square")
                            }
                        }
                    }
                    .onDelete(perform: viewModel.delete)
                }
            }
            .navigationTitle("todo for Dima")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
