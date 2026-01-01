//
//  RegisterView.swift
//  alphatodoapp
//
//  Created by Celil Öz on 18.11.2025.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = RegsiterViewViewModel()
    var body: some View {
        NavigationStack{
            VStack{
                //Header
                HeaderView()
                //Register formu
                Form{
                    if !viewModel.errorMessage.isEmpty{
                        Text(viewModel.errorMessage)
                            .foregroundStyle(.red)
                    }
                    Section(header: Text("Kayıt Formu")) {
                        TextField("Tam adınız", text:$viewModel.name)
                            .autocorrectionDisabled()
                        TextField("Email adresiniz", text:$viewModel.email)
                            .autocorrectionDisabled()
                            .autocapitalization(.none)
                        SecureField("Şifreniz",text: $viewModel.password)
                    }
                    
                }
                .frame(height: 300)
                BigButton(title: "Kayıt ol"){
                    viewModel.register()
                }
                Spacer()
                
            }
        }
    }
}

#Preview {
    RegisterView()
}
