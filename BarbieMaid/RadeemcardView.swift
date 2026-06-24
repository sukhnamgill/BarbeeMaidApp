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
            HStack{
                Text("Your Coupon")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.purple)
                    .fontDesign(.serif)
                
                Image(systemName: "qrcode")
                    .resizable()
                    .scaledToFit()
                    .frame(height:30)
                    .padding(.horizontal)
                    .foregroundStyle(Color .purple)
                Spacer()
                
            }
            .padding(.horizontal)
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
            .background(LinearGradient(colors: [.blue,.purple], startPoint: .topLeading, endPoint: .bottomTrailing))
            .cornerRadius(20)
            .padding(2)
            .shadow(color:.secondary,radius: 3,x:3,y: 3)
            
            HStack{
                Text("Directions:")
                    .bold()
                Text("Copy the Coupon Code and Share while billing and get rewards and coupon discount.")
                    .font(.caption)
                
            }
            .padding()
            
            
        }
    }
}

#Preview {
    RadeemcardView(title: "10$ Worth on First Laundry", coupanCode: "3GSPKV56N")
}
