//
//  MainView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-03-21.
//

import SwiftUI

struct MainView: View {
    @AppStorage("name") var name: String = ""
        
    @State private var searchText = ""
    let row = [
        GridItem(.flexible(minimum: 75)),
        GridItem(.flexible(minimum :75))
        //        GridItem(.flexible(minimum :75))
        
        
        
        
    ]
    let rowsOfHGrid = [
        GridItem(.flexible(minimum: 200))
    ]
    var fruits:[String] = ["house","painter","babbysitter","laundry"]
    var body: some View {

        NavigationStack {

            ScrollView {

                VStack {

                    // Slideshow
                    TabView {
                        ForEach(fruits, id: \.self) { item in
                            Image(item)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 220)
                                .clipped()
                                .cornerRadius(15)
                                .padding(.horizontal)
                        }
                    }
                    .frame(height: 220)
                    .tabViewStyle(.page)

                    // Title
                    Text("Our Services")
                        .font(.largeTitle.bold())
                        .padding(.top)

                    // Grid
                    LazyVGrid(columns: row, spacing: 15) {

                        NavigationLink {
                            LaundryServiceView()
                        } label: {
                            ServiceCard(
                                title: "Laundry Service",
                                icon: "washer.fill",
                                color: .purple
                            )
                        }

                        NavigationLink {
                            ResidentialView(
                                title: "Residential Cleaning",
                                imagename: "house.circle.fill",
                                subtitle: "Professional House Cleaning service"
                            )
                        } label: {
                            ServiceCard(
                                title: "Residential Cleaning",
                                icon: "house.circle.fill",
                                color: .indigo
                            )
                        }

                        NavigationLink {
                            MovingServiceView()
                        } label: {
                            ServiceCard(
                                title: "Moving Service",
                                icon: "truck.box.fill",
                                color: .green
                            )
                        }

                        NavigationLink {
                            BabysitterBookingView()
                        } label: {
                            ServiceCard(
                                title: "Baby Sitting",
                                icon: "figure.2.and.child.holdinghands",
                                color: .brown
                            )
                        }

                        NavigationLink {
                            ResidentialView(
                                title: "House Helper",
                                imagename: "person.badge.shield.checkmark.fill",
                                subtitle: "Professional House Helper",
                                hourPrice: 35.99
                            )
                        } label: {
                            ServiceCard(
                                title: "House Helper",
                                icon: "person.badge.shield.checkmark.fill",
                                color: .blue
                            )
                        }

                        NavigationLink {
                            ResidentialView(
                                title: "Painter Pro",
                                imagename: "paintbrush.fill",
                                subtitle: "Professional Painter",
                                hourPrice: 39.50
                            )
                        } label: {
                            ServiceCard(
                                title: "Painter Pro",
                                icon: "paintbrush.fill",
                                color: .pink
                            )
                        }
                        //newly added
                        NavigationLink {
                            ResidentialView(
                                title: "Commercial Cleaning",
                                imagename: "house.lodge.fill",
                                subtitle: "Professional Commercial Cleaning",
                                hourPrice: 45.99
                            )
                        } label: {
                            ServiceCard(
                                title: "Comm. Cleaning",
                                icon: "house.lodge.fill",
                                color: .orange
                            )
                        }

                        NavigationLink {
                            MovingServiceView(
                                title: "Junk Removal",
                                subtitle: "Professional Junk Removal",
                                imagename: "xmark.bin.fill",
                                propertyTypes: ["Junk Removal"]
                            )
                        } label: {
                            ServiceCard(
                                title: "Junk Removal",
                                icon: "xmark.bin.fill",
                                color: .mint
                            )
                        }
                        
                        
                    }
                    .buttonStyle(.plain)
                    .padding()
                }
                            }
            .navigationTitle("BARBEE MAIDS ")
            
            
        }
        
    }
    }

#Preview {
    MainView()
}
