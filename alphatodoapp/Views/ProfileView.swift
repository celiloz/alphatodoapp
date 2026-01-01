//
//  ProfileView.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI
import FirebaseAuth

struct ProfileView: View {
    
    @StateObject var viewModel = ProfileViewViewModel()
    init() {
        
    }
    var body: some View {
        NavigationView{
            VStack {
                
            }
            .navigationTitle("Profil")
        }
    }

#Preview {
    ProfileView()
}
}
