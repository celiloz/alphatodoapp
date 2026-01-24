//
//  ToDoListViewViewModel.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import Foundation
import SwiftUI
import Combine
import FirebaseFirestore

class ToDoListViewViewModel: ObservableObject{
    @Published var showingNewItemView = false
    init(userId: String) {
        self.userId = userId
    }
    
    private let userId: String
    
    func delete(id:String){
        let db = Firestore.firestore()
        
        db.collection("users")
            .document(userId)
            .collection("todos")
            .document(id)
            .delete()
            
    }
}
