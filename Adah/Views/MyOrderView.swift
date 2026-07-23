//
//  MyOrderView.swift
//  Adah
//
//  Created by Radhika Anand on 16/04/25.
//

import UIKit

import SwiftUI

// MARK: - Model
struct Order: Identifiable {
    let id = UUID()
    let productName: String
    let quantity: Int
    let price: Double
    let orderDate: Date
    let status: OrderStatus
}

enum OrderStatus: String {
    case pending = "Pending"
    case shipped = "Shipped"
    case delivered = "Delivered"
    case cancelled = "Cancelled"
    
    var color: Color {
        switch self {
        case .pending: return .orange
        case .shipped: return .blue
        case .delivered: return .green
        case .cancelled: return .red
        }
    }
}

// MARK: - ViewModel (Sample Data)
class OrderViewModel: ObservableObject {
    @Published var orders: [Order] = [
        Order(productName: "Classic White T-Shirt", quantity: 2, price: 19.99, orderDate: Date().addingTimeInterval(-86400 * 3), status: .delivered),
        Order(productName: "Blue Denim Jeans", quantity: 1, price: 49.99, orderDate: Date().addingTimeInterval(-86400 * 7), status: .shipped),
        Order(productName: "Leather Jacket", quantity: 1, price: 129.99, orderDate: Date().addingTimeInterval(-86400 * 1), status: .pending),
        Order(productName: "Black Sneakers", quantity: 1, price: 79.99, orderDate: Date().addingTimeInterval(-86400 * 10), status: .cancelled)
    ]
}

// MARK: - View
struct MyOrderListView: View {
    @ObservedObject var viewModel = OrderViewModel()
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()
    
    var body: some View {
        NavigationStack {
            List(viewModel.orders) { order in
                OrderRow(order: order, dateFormatter: dateFormatter)
            }
            .navigationTitle("My Orders")
        }
    }
}

struct OrderRow: View {
    let order: Order
    let dateFormatter: DateFormatter
    
    var body: some View {
        HStack(spacing: 16) {
            // Product Image Placeholder
            Image(systemName: "tshirt.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .foregroundColor(.accentColor)
                .padding(8)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(order.productName)
                    .font(.headline)
                
                Text("Quantity: \(order.quantity)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text("Ordered on: \(dateFormatter.string(from: order.orderDate))")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                Text(String(format: "$%.2f", order.price))
                    .font(.headline)
                
                Text(order.status.rawValue)
                    .font(.caption)
                    .fontWeight(.bold)
                    .padding(6)
                    .background(order.status.color.opacity(0.2))
                    .foregroundColor(order.status.color)
                    .cornerRadius(6)
            }
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Preview
struct MyOrderListView_Previews: PreviewProvider {
    static var previews: some View {
        MyOrderListView()
    }
}
