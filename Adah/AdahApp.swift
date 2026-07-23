//
//  AdahApp.swift
//  Adah
//
//  Created by Radhika Anand on 11/04/25.
//

import SwiftUI

@main
struct AdahApp: App {
    
    @StateObject private var appRootManager = AppRootManager()
    
    var body: some Scene {
        
        WindowGroup {
            Group {
                switch appRootManager.currentRoot {
                case .splash:
                    LoginView()
             
                case .home:
                    BottomTab()
                }
            }
            .environmentObject(appRootManager)
        }
    }
}
