//
//  LoginView.swift
//  Adah
//
//  Created by Radhika Anand on 17/04/25.
//


import SwiftUI

final class AppRootManager: ObservableObject {
    
    @Published var currentRoot: eAppRoots = .splash
    
    enum eAppRoots {
        case splash
        case home
    }
}


struct LoginView: View {
    //MARK: - Varibales/Objects
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var isLoginDisabled: Bool = true
    @State private var showingAlert = false
    @State private var isLoggedIn: Bool = false
    
    @EnvironmentObject private var appRootManager: AppRootManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Login")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 40)

                // Username TextField
                VStack(alignment: .leading, spacing: 6) {
                    Text("Username")
                        .font(.headline)
                    TextField("Enter your username", text: $username)
                        .textInputAutocapitalization(.none)
                        .disableAutocorrection(true)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }

                // Password SecureField
                VStack(alignment: .leading, spacing: 6) {
                    Text("Password")
                        .font(.headline)
                    SecureField("Enter your password", text: $password)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }

                // Login Button
                Button(action: {
                    // Validate credentials here
                    if username.isEmpty || password.isEmpty {
                        showingAlert = true
                    } else {
                        isLoggedIn = true
                        appRootManager.currentRoot = .home
                        
//                        WindowGroup {
//                            BottomTab() // This is your root TabView
//                        }
//                        NavigationLink(destination: BottomTab(), isActive: $isLoggedIn) {
//                            EmptyView()
//                        }
                        // Perform login action
                        //print("Logging in with username: \(username)")
                    }
                }) {
                    Text("Login")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(username.isEmpty || password.isEmpty ? Color.gray : Color.blue)
                        .cornerRadius(8)
                }
                .disabled(username.isEmpty || password.isEmpty)
                .alert("Error", isPresented: $showingAlert, actions: {
                    Button("OK", role: .cancel) {
                        WindowGroup {
                            BottomTab() // This is your root TabView
                        }
                    }
                }, message: {
                    Text("Please enter both username and password.")
                })
                
                
                // Hidden NavigationLink that activates when isLoggedIn is true
                //                NavigationLink(destination: BottomTab(), isActive: $isLoggedIn) {
                //                    EmptyView()
                //                }
                Spacer()
            }
            .padding(.horizontal, 24)
            .navigationTitle("Welcome")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
