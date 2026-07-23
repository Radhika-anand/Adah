//
//  AuthenticationModel.swift
//  Adah
//
//  Created by Radhika Anand on 12/05/25.
//

import UIKit
import Supabase

enum AuthAction: String, CaseIterable {
    case signUp = "Sign Up"
    case signIn = "Sign In"
}

final class AuthenticationModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var authAction: AuthAction = .signUp
    
    let supabase = SupabaseClient(supabaseURL: Secrets.projectURL, supabaseKey: Secrets.apiKey)
    
    func signUp() async throws {
        let response = try await supabase.auth.signUp(email: email, password: password)
    }
    
    func signIn() async throws {
        let session = try await supabase.auth.signIn(email: email, password: password)
    }
    
    func isUserAuthenticated() async {
        do {
            _ = try await supabase.auth.session.user
            isAuthenticated = true
        } catch {
            isAuthenticated = false
        }
    }
    func SignOut() async throws {
        try await supabase.auth.signOut()
        isAuthenticated = false
    }
    func authorize() async throws {
        switch authAction {
        case .signUp:
            try await signUp()
        case .signIn:
            try await signIn()
        }
    }
}
