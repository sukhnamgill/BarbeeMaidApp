//
//  Offerview.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//

import SwiftUI

struct Offerview: View {
    @AppStorage("userEmail") var userEmail: String = ""
    @StateObject var radeemDB = RadeemSys()
    @StateObject private var db = OfferModel()
    
    var body: some View {
        NavigationStack{
                    VStack{
                    VStack{
                        HStack{
                            Image("bonus")
                                .resizable()
                                .scaledToFit()
                                .frame(height:80)
                            Text("Bonus & Offers")
                                .font(.largeTitle.bold())
                                .fontDesign(.rounded)
                        }
                        Text("Enjoy Trending Offers and Got Bonus")
                            .foregroundStyle(Color.secondary)
                    }
                    .padding(.horizontal , 30)
                    .padding(.vertical)
                    .background(.ultraThinMaterial)
                    .cornerRadius(10)
                    List(db.offerList) { item in
                        if userEmail == item.email || item.email == "All"{
                            NavigationLink(destination: offerDetailView(data:Offer(email: item.email, title: item.title, image: item.image, description: item.description,coupanCode:item.coupanCode,offerCode:item.offerCode,expiry: item.expiry))) {
                                HStack{
                                    Image(uiImage: item.image)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 150)
                                        .cornerRadius(20)
                                        .shadow(color:.secondary,radius: 2)
                                    
                                }
                                
                            }
                        }
                    }
                }
                
            }
            
            .refreshable {
                db.fetchOffers()
                
            }
            .onAppear{
                db.fetchOffers()
            }
            
        }
    }


#Preview {
    Offerview()
}
