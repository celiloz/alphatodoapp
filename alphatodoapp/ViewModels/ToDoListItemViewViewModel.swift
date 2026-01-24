//
//  ToDoListItemViewViewModel.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import Foundation
import Combine
import FirebaseAuth
import  FirebaseFirestore

class ToDoListItemViewViewModel: ObservableObject {
    init(){
        
    }
    
    func toggleDone(item: ToDoListItem){
        var itemCopy = item
        itemCopy.setDone(!item.isDone)
        
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        let db = Firestore.firestore()
        db.collection("users")
            .document(uid)
            .collection("todos")
            .document(item.id)
            .setData(itemCopy.asDictionary())
    }
}
