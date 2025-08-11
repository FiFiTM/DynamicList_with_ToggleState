//
//  ContentView.swift
//  DynamicList_with_ToggleState
//
//  Created by Bartosz Pabian on 11/08/2025.
//

import SwiftUI

struct GroceryItem: Identifiable {
    let id = UUID()
    let name: String
    var isCompleted: Bool
}

struct GroceryListView: View {
    @State private var groceryItems = [
        GroceryItem(name: "Milk", isCompleted: false),
        GroceryItem(name: "Bread", isCompleted: true),
        GroceryItem(name: "Eggs", isCompleted: false),
        GroceryItem(name: "Apples", isCompleted: false),
        GroceryItem(name: "Chicken", isCompleted: true),
        GroceryItem(name: "Rice", isCompleted: false),
        GroceryItem(name: "Tomatoes", isCompleted: false),
        GroceryItem(name: "Cheese", isCompleted: false)
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(0..<groceryItems.count, id: \.self) { index in
                    HStack {
                        Text(groceryItems[index].name)
                            .font(.body)
                            .strikethrough(groceryItems[index].isCompleted)
                            .foregroundColor(groceryItems[index].isCompleted ? .gray : .primary)
                        
                        Spacer()
                        
                        Toggle("", isOn: $groceryItems[index].isCompleted)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Grocery List")
        }
    }
}

#Preview {
    GroceryListView()
}
