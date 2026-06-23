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
        VStack{
            Text("Offers")
            List(db.offerList) { item in
                if userEmail == item.email || item.email == "All"{
                    HStack{
                        VStack{
                            Text(item.title)
                                .font(.headline)
                            
                            Text(item.description)
                                .font(.subheadline)
                        }
                        
                        Image(uiImage: item.image)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)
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
