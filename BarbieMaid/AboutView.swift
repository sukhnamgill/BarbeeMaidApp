//
//  Untitled.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-19.
//

//
//  AboutView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-19.
//

import SwiftUI

struct AboutView: View {
    
    var body: some View {
        
        ScrollView {
            
            VStack(spacing: 20) {
                
                // Logo / Image
                HStack{
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 75, height: 75)
                    //                    .padding(.top)
                        .cornerRadius(10)
                    
                    // App Name
                    Text("Barbee Maids")
                        .font(.largeTitle.bold())
                    
                    
                }
                Text("Professional Home & Personal Services")
                    .font(.headline)
                    .foregroundStyle(.gray)
                // About Section
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("About Us")
                        .font(.title2.bold())
                    
                    Text("""
Barbee Maid provides trusted and professional services to make your daily life easier and more comfortable.

Our goal is to deliver high-quality, reliable, and friendly service to every customer.

If by any chance , You want to make updation in the order, or want cancel or delay you can contact our team and by verifying details you can update your appointment

You can become the member of our business family, To apply for a job.
""")
                    .font(.caption)
                    .foregroundStyle(.gray)
                    Link(
                        "Apply for a Job",
                        destination: URL(string: "https://docs.google.com/forms/d/e/1FAIpQLSdTwFEWbULR8H2jStVEpf5ynnpNoEbGo-QNKM-BoBrNjGJWtw/viewform?usp=publish-editor")!
                    )
                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .padding(.horizontal)
                
                
                // Services
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Town Popular Services")
                        .font(.title2.bold())
                    
                    serviceRow(icon: "house.fill",
                               title: "House Cleaning")
                    
                    serviceRow(icon: "washer.fill",
                               title: "Laundry Service")
                    
                    serviceRow(icon: "truck.box.fill",
                               title: "Moving Services")
                    
                    serviceRow(icon: "trash",
                               title: "Junk Removal")
                    
                    
                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .padding(.horizontal)
                
                
                // Contact Section
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Contact Us")
                        .font(.title2.bold())
                    
                    HStack {
                        Image(systemName: "phone.fill")
                            .foregroundStyle(.green)
                        
                        Text("+1 819 919 2373")
                            .font(.headline)
                    }
                    
                    HStack(alignment: .top) {
                        Image(systemName: "location.fill")
                            .foregroundStyle(.red)
                        
                        Text("Service Available Only in (Charlottetown ,Strarford,Cornwall), Prince Edward Island,Canada")
                            .font(.headline)
                    }
                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .padding(.horizontal)
                
                
                Spacer(minLength: 30)
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    
    // MARK: - Service Row
    
    func serviceRow(icon: String, title: String) -> some View {
        
        HStack(spacing: 15) {
            
            Image(systemName: icon)
                .frame(width: 35, height: 35)
                .foregroundStyle(.white)
                .background(Color.pink)
                .clipShape(Circle())
            
            Text(title)
                .font(.headline)
            
            Spacer()
        }
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
