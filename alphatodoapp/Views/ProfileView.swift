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
                
                if let user = viewModel.user{
                    profile(user:user)
                }else{
                    Text("Profil yükleniyor...")
                }
                
                
                
                //logout
                BigButton(title:"Çıkış Yap"){
                    viewModel.logout()
                }
            }
            .navigationTitle("Profil")
        }
        .onAppear{
            viewModel.fetchUser()
        }
    }
    
    @ViewBuilder
    func profile(user:User) -> some View{
        Image(systemName: "person.circle")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundStyle(Color.blue)
            .frame(width: 125, height: 125)
        VStack{
            HStack{
                Text("İsim:")
                Text(user.name)
            }
            HStack{
                Text("Mail:")
                Text(user.email)
            }
            HStack{
                Text("Kayıt Tarihi:")
                Text("\(Date.init(timeIntervalSince1970: user.joined).formatted(date: .abbreviated, time: .shortened))")
            }
        }
    }

#Preview {
    ProfileView()
}
}
