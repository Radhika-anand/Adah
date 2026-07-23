//
//  HomeView.swift
//  Adah
//
//  Created by Radhika Anand on 15/04/25.
//
import SwiftUI

struct SectionModel: Identifiable {
    let id = UUID()
    let title: String
    let items: [String]
}

struct HomeView: View {
    
    // Sample data
    let sections: [SectionModel] = [
        SectionModel(title: "New Arrivals", items: ["Cord Sets", "Short Kurtis", "Suits", "Dresses"]),
        SectionModel(title: "Best Sellers", items: ["Suits", "Digital Print", "Designer", "Hand Painted"]),
        SectionModel(title: "Summer Cool", items: ["Cotton Suits", "Pastel Shades", "Cord Sets"])
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(sections) { section in
                    Section(header: Text(section.title).font(.headline)) {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(section.items, id: \.self) { item in
                                    ItemCardView(name: item)
                                }
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                        }
                        .listRowInsets(EdgeInsets()) // optional: remove default padding
                        .listRowBackground(Color.clear)
                    }
                }
            }
            .navigationTitle("Collection")
            .font(.caption2)
        }
    }
}

struct ItemCardView: View {
    let name: String
    
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.blue.opacity(0.2))
                .frame(width: 150, height: 150)
                .overlay(Text(name.prefix(1)).font(.largeTitle))
            
            Text(name)
                .font(.callout)
                .foregroundColor(.primary)
        }
        .frame(width: 150)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}

// MARK: - Preview
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
