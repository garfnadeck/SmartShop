//
//  LoginScreen.swift
//  SmartShop
//
//  Created by Thiago Serrão Braule Pinto on 9/16/25.
//

import SwiftUI

struct LoginScreen: View {
    @Environment(\.authenticationController) private var authenticationController
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var message: String = ""
    
    @AppStorage("userId") private var userId: Int?
    
    
    private var isFormValid: Bool{
        !username.isEmptyWhiteSpace && !password.isEmptyWhiteSpace
    }
    
    private func login() async{
        do{
            let response = try await authenticationController.login(
                username: username,
                password: password
            )
            
            guard let token = response.token,
                  let userId = response.userId, response.success
            else{
                message = response.message ?? "Request cannot be completed"
                return
            }
            
            print(token)
            Keychain.set(token, forKey: "jwttoken")
            self.userId = userId
            
            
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
            Button("Login"){
                Task {
                    await login()
                }
            }
            .disabled(!isFormValid)
            
            Text(message)
        }
        .navigationDestination(item: $userId, destination: {_ in Text("Home Screen")} )
        .navigationTitle("Login")
    }
}

#Preview {
    NavigationStack{
        LoginScreen()
    }
    .environment(\.authenticationController, .development)
}
