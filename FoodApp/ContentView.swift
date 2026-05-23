//
//  ContentView.swift
//  FoodApp
//
//  Created by vinayagamoorthi on 26/01/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                TopView()
                AmenitiesView()
                ItemView()
                BottomView()
            }
            .padding(20)
            .frame(maxHeight: .infinity)
        }
    }
}

struct TopView: View {
    var body: some View {
        Text("Restaurant View")
            .font(.system(size: 24))
            .fontWeight(.regular)
            .padding(.bottom, 20)
            .frame(maxWidth: .infinity, alignment: .center)
        Image("burger")
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .frame(height: 170)
            .cornerRadius(30)
        Text("Moon Restaurant")
            .font(.system(size: 28))
            .fontWeight(.bold)
            .padding(.top, 20)
        Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s")
            .font(.system(size: 20))
            .fontWeight(.regular)
            .padding(.top, 10)
            .foregroundColor(Color.gray)
    }
}

struct AmenitiesView: View {
    
    let images: [String] = ["star", "time"]
    let amenities: [String] = ["4.7", "20 min"]
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 20) {
                ForEach(0..<images.count, id: \.self) { i in
                    HStack() {
                        Image(images[i])
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25, height: 25)
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.orange)
                        Text(amenities[i])
                    }
                }
            }
        }
        .padding(.top, 20)
    }
}

struct ItemView: View {
    
    let items: [String] = ["Burger", "Sandwich"]
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 20) {
                ForEach(0..<items.count, id: \.self) { index in
                    let textColor = index == 0 ? Color.white : Color.black
                    let bgColor = index == 0 ? Color.orange : Color.white
                    let borderColor = index == 0 ? Color.orange : Color.gray
                    
                    Button(action: {
                        print("Button tapped")
                    }) {
                       Text(items[index])
                            .padding()
                            .font(.system(size: 18))
                            .background(bgColor)
                            .foregroundColor(textColor)
                            .clipShape(.rect(cornerRadius: 30))
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(borderColor, lineWidth: 1)
                            )
                    }
                }
            }
        }
        .padding(.top, 20)
    }
    
}

struct BottomView: View {
    
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(alignment: .leading) {
           Text("Burger (10)")
                .font(.system(size: 24))
                .fontWeight(.medium)
            LazyVGrid(columns: columns, spacing: 25) {
                ForEach(0..<5, id: \.self) { item in
                    VStack(alignment: .center) {
                        Image("burger-cell")
                            .resizable()
                            .frame(width: 110, height: 100)
                        HStack() {
                            Text("Cheese burger")
                                .font(.system(size: 18))
                                .fontWeight(.semibold)
                            Spacer()
                            Image("add-icon")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 30, height: 30)
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.orange)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(15)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.white)
                            .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y: 5)
                    )
                }
            }
            .padding(.horizontal)
        }
        .padding(.top, 20)
    }
}

#Preview {
    ContentView()
}
