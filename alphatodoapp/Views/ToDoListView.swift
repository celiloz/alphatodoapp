//
//  ToDoListView.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI

struct ToDoListView: View {
    @StateObject var viewModel = ToDoListViewViewModel()
    private let userId : String
    init (userId: String) {
        self.userId = userId
    }
    var body: some View {
        NavigationView{
            VStack {
                List{
                    Text("asd")
                    Text("asd")
                    Text("asd")
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Görevler")
            .toolbar{
                Button{
                    //sheet açma
                    viewModel.showingNewItemView = true
                }label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $viewModel.showingNewItemView, content: {
                NewItemView(newItemPresented:$viewModel.showingNewItemView)
            })
        }
    }
}

#Preview {
    ToDoListView(userId: "asdasd")
}
