//
//  offerDetailView.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//

import SwiftUI

struct offerDetailView: View {
    var data:Offer
    var body: some View {
        
        VStack{
            ScrollView{
                HStack{
                    Text(data.title)
                        .font(.largeTitle.bold())
                        .fontDesign(.rounded)
                    Spacer()
                }
                .padding()
                .background(LinearGradient(colors: [.red,.yellow], startPoint: .topTrailing, endPoint: .bottomLeading))
                .cornerRadius(10)
                .padding(.horizontal)
                .shadow(color:.primary,radius: 4)
                Image(uiImage: data.image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .shadow(color:.secondary,radius: 5)

                
                VStack(alignment:.leading){
                    Text("Description:")
                        .font(.title3.bold())
                    Text(data.description)
                        .font(.body)
                        .fontDesign(.rounded)
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(10)
                .shadow(color:.secondary,radius: 5)
                
                
            }
        }
    }
}

#Preview {
    offerDetailView(data: Offer(email: "Sukhnam", title: "$20 Bonus", image: UIImage(named: "logo")!, description: "This is the descriipton about the offer and the bonus"))
}
