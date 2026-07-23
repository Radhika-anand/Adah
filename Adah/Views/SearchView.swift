//
//  SearchView.swift
//  Adah
//
//  Created by Radhika Anand on 16/04/25.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    
    // Sample data for the grid
    let items = ["Chicken Kari", "Ethnic", "Libas", "Nazakat", "Cotton Suit", "Floral Print", "Digital Print", "Cord Set", "Suit", "Cocktail dress", "Handmade design", "Designer", "Hand Painted", "Pastel Shade", "Anarkali"] //Array(1...20).map { "Item \($0)" }

       var body: some View {
           VStack {
               SearchBar(text: $searchText)
                   .safeAreaPadding(.top, 15)
               
    // Add the LazyVGrid below the search bar
                ScrollView {
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {
                        ForEach(filteredItems, id: \.self) { item in
                            Text(item)
                                .frame(maxWidth: .infinity, minHeight: 100)
                                .background(Color.blue.opacity(0.3))
                                .cornerRadius(8)
                                .padding(4)
                        }
                    }
                    .padding()
                }
            }
        }
// Filtered items based on the search text
    var filteredItems: [String] {
        if searchText.isEmpty {
            return items
        } else {
            return items.filter { $0.lowercased().contains(searchText.lowercased()) }
        }
    }
}

   

struct SearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            TextField("Search...", text: $text)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .frame(height: 35) // Set height explicitly
                .padding(.horizontal, 8)
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(8)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

// MARK: - Preview
struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView()
    }
}
