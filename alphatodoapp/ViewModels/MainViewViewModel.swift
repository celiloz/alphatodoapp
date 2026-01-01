//
//  MainViewViewModel.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import Foundation
import FirebaseAuth
import Combine

class MainViewViewModel: ObservableObject {
    @Published var currentUserId : String = ""
    
    init(){
        Auth.auth().addStateDidChangeListener{[weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUserId = user?.uid ?? ""
            }
        }
    }
    
    public var isSingedIn: Bool {
        return Auth.auth().currentUser != nil
    }
}
