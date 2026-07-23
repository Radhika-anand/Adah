//
//  ProfileView.swift
//  Adah
//
//  Created by Radhika Anand on 17/04/25.
//

import SwiftUI

struct ProfileView: View {
    // Sample user data
    @State private var userName: String = "John Doe"
    @State private var email: String = "john.doe@example.com"
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    HStack(alignment: .center, spacing: 15) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundColor(.blue)
                            .padding(.top, 10)
                        VStack(alignment: .leading, spacing:  5){
                            Text(userName)
                                .font(.title2)
                                .fontWeight(.semibold)
                            
                            Text(email)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .padding(.horizontal, 15)
                    
                    // MARK: - Options List
                    LazyVStack(spacing: 15) {
                        NavigationLink(destination: MyWishlistView()) {
                            OptionCell(title: "My Wishlist", systemImage: "heart")
                        }
                            NavigationLink(destination: PrivacyPolicyView()) {
                                OptionCell(title: "Privacy Policy", systemImage: "lock.shield")
                            }
                            NavigationLink(destination: ReturnPolicyView()) {
                                OptionCell(title: "Return Policy", systemImage: "dollarsign.circle")
                            }
                            NavigationLink(destination: RefundPolicyView()) {
                                OptionCell(title: "Refund Policy", systemImage: "dollarsign.circle")
                            }
                            NavigationLink(destination: ContactUsView()) {
                                OptionCell(title: "Contact Us", systemImage: "phone")
                            }
                            NavigationLink(destination: ChatWithUsView()) {
                                OptionCell(title: "Chat with Us", systemImage: "message")
                            }
                            
                        
                    }
                    .padding(20)
                   // .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                    //}
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                   // .listStyle(InsetGroupedListStyle())
                    
                   //Spacer()
                    
                    // MARK: - Logout Button
                    Button(action: {
                        // Handle logout action here
                        print("Logout tapped")
                    }) {
                        Text("Logout")
                            .foregroundColor(.blue)
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.blue, lineWidth: 2) // Red border with width 2
                                    )
                            .cornerRadius(10)
                    }
                    .padding([.leading, .trailing, .bottom], 20)
                }
                .navigationTitle("Profile")
            }
        }
     }
}
struct OptionCell: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.blue)
                .frame(width: 24, height: 24)
            Text(title)
                .foregroundColor(.primary)
            Spacer()
//            Image(systemName: "chevron.right")
//                .foregroundColor(.gray)
        }
        .padding(12)
        .background(Color.gray.opacity(0.09)) // Cell background
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Placeholder Views for Navigation Links

struct AboutUsView: View {
    var body: some View {
        Text("About Us Content")
            .navigationTitle("About Us")
            .padding()
    }
}

struct PrivacyPolicyView: View {
    var body: some View {
        Text("Privacy Policy Content")
            .navigationTitle("Privacy Policy")
            .padding()
    }
}

struct ShippingPolicyView: View {
    var body: some View {
        Text("Shipping Policy Content")
            .navigationTitle("Shipping Policy")
            .padding()
    }
}

struct ReturnPolicyView: View {
    var body: some View {
        Text("Return Policy Content")
            .navigationTitle("Return Policy")
            .padding()
    }
}

struct RefundPolicyView: View {
    var body: some View {
        Text("Refund Policy Content")
            .navigationTitle("Refund Policy")
            .padding()
    }
}

struct ContactUsView: View {
    var body: some View {
        Text("Contact Us Content")
            .navigationTitle("Contact Us")
            .padding()
    }
}

struct ChatWithUsView: View {
    var body: some View {
        Text("Chat with Us Content")
            .navigationTitle("Chat with Us")
            .padding()
    }
}

struct MyWishlistView: View {
    var body: some View {
        Text("My Wishlist Content")
            .navigationTitle("My Wishlist")
            .padding()
    }
}

// MARK: - Preview
struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}
