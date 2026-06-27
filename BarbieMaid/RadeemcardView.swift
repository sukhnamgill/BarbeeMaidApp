//
//  RadeemcardView.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 24/06/26.
//

import SwiftUI

struct RadeemcardView: View {
    var title:String
    var coupanCode:String
    @State var copied:Bool = false
    var body: some View {
        VStack{
            ScrollView{
                VStack{
                    Text("Offer & Coupon Card")
                        .font(.largeTitle.bold())
                    Text("Your Special Offer is here")
                        .foregroundStyle(.secondary)
                    Image("finalpayment")
                        .resizable()
                        .scaledToFit()
                        .frame(height:300)
                    
                    
                    
                }
                .padding()
                VStack{
                    
                    VStack{
                        Text(title)
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                            .fontDesign(.serif)
                        HStack{
                            Text("Coupon Code:")
                                .foregroundStyle(Color .white)
                            
                            Text(coupanCode)
                                .foregroundStyle(Color.white)
                                .font(.title3.bold())
                                .textSelection(.enabled)
                            
                            Button {
                                UIPasteboard.general.string = coupanCode
                                
                                withAnimation {
                                    copied = true
                                }
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    copied = false
                                }
                            } label: {
                                Image(systemName: copied ? "checkmark.circle.fill" : "doc.on.doc")
                                    .font(.title3)
                            }
                            .buttonStyle(.plain)
                        }
                        .foregroundStyle(.white)
                        
                        
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 200)
                .background(LinearGradient(colors: [.indigo,.green], startPoint: .topLeading, endPoint: .bottomTrailing))
                .cornerRadius(10)
                .padding()
                .shadow(color:.secondary,radius: 3,x:3,y: 3)
                
                VStack(alignment:.leading){
                    Text("Directions:")
                        .bold()
                    Text("Copy the Coupon Code and Share while billing and get rewards and coupon discount.")
                        .font(.caption)
                    
                }
                .padding()
                .background(.blue.opacity(0.2))
                .cornerRadius(3)
                
                
            }
        }
    }
}

#Preview {
    RadeemcardView(title: "10$ Worth on First Laundry", coupanCode: "3GSPKV56N")
}
