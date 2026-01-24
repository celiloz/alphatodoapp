//
//  ToDoListView.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI
import FirebaseFirestore

struct ToDoListView: View {
    @StateObject var viewModel : ToDoListViewViewModel
    @FirestoreQuery var items : [ToDoListItem]
    private let userId : String
    init (userId: String) {
        self.userId = userId
        self._items = FirestoreQuery(collectionPath:"users/\(userId)/todos")
        self._viewModel = StateObject(wrappedValue: ToDoListViewViewModel(userId: userId))
    }
    var body: some View {
        NavigationView{
            VStack {
                List(items){ item in
                    ToDoListItemView(item:item)
                        .swipeActions{
                            Button("Sil"){
                                viewModel.delete(id: item.id)
                            }
                            .background(Color.red)
                        }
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
