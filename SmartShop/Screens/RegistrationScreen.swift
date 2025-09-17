//
//  RegistrationScreen.swift
//  SmartShop
//
//  Created by Thiago Serrão Braule Pinto on 9/16/25.
//

import SwiftUI

struct RegistrationScreen: View {
    @Environment(\.authenticationController) private var authenticationController
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var message: String = ""
    
    
    private var isFormValid: Bool{
        !username.isEmptyWhiteSpace && !password.isEmptyWhiteSpace
    }
    
    private func register() async{
        do{
            let response = try await authenticationController.register(
                username: username,
                password: password
            )
            if response.success{
                //dismiss the sheet
                
            }else{
                message = response.message ?? ""
            }
            
        } catch{
            message = error.localizedDescription
        }
    }
    
    var body: some View {
        Form{
            TextField("Username", text: $username)
                .textInputAutocapitalization(.never)
            SecureField("Password",text:$password)
            Button("Register"){
                Task {
                    await register()
                }
            }
            .disabled(!isFormValid)
            
            Text(message)
        }
        .navigationTitle("Register")
    }
}

#Preview {
    NavigationStack{
        RegistrationScreen()
    }
    .environment(\.authenticationController, .development)
}
