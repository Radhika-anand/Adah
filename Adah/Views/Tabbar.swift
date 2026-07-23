//
//  Tabbar.swift
//  Adah
//
//  Created by Radhika Anand on 11/04/25.
//

import SwiftUI

struct BottomTab: View {
    
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            
            NavigationStack {
                SearchView()
            }
            .tabItem {
                Label("Search", systemImage: "magnifyingglass")
            }
            
            NavigationStack {
                MyOrderListView()
            }
            .tabItem {
                Label("My Orders", systemImage: "person")
            }
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("Profile", systemImage: "house")
            }
        }
        //.navigationBarHidden(true)
    }
}

// MARK: - Preview
struct BottomTab_Previews: PreviewProvider {
    static var previews: some View {
        BottomTab()
    }
}
