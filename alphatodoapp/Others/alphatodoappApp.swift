//
//  alphatodoappApp.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI
import FirebaseCore

@main
struct alphatodoappApp: App {
    
    init (){
        FirebaseApp.configure()
    }
    
    var body: some Scene {

        
        WindowGroup {
            MainView()
        }
    }
}
