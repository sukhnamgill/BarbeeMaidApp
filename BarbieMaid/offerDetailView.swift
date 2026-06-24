//
//  offerDetailView.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//

import SwiftUI

struct offerDetailView: View {
    @State var status:Bool = false
    @State var sheetOpen:Bool = false
    @StateObject var radeemSys = RadeemSys()
    var data:Offer
    var body: some View {
        
        VStack{
            ScrollView{
                HStack{
                    Text(data.title)
                        .font(.largeTitle.bold())
                        .fontDesign(.monospaced)
                        .foregroundStyle(Color .launchscreencolor)
                    Spacer()
                }
                .padding()
//                .background(LinearGradient(colors: [.red,.yellow], startPoint: .topTrailing, endPoint: .bottomLeading))
                .cornerRadius(10)
                .padding(.horizontal)
//                .shadow(color:.primary,radius: 4)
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
                        .font(.caption)
                        .fontDesign(.rounded)
                    
                    Text("Valid Till:")
                        .font(.title3.bold())
                    if status{
                        Text("The Coupan or Offer is Used")
                            .font(.caption.bold())
                            .foregroundStyle(Color.red)
                    }
                    else{
                        Text(data.expiry,style:.date)
                            .foregroundStyle(Color.blue)
                    }
                    
                    Text("Note: Please use the coupon code after completing the service, during Paymant share the Coupon-code and show ticket to serviceman and Enjoy your Rewards.\nYou can use the coupon only once ,So Do not Click on Use button before billing of service ")
                        .font(.caption)
                        .padding()

                        .background(.yellow.opacity(0.3))
                        .cornerRadius(10)
                        .foregroundStyle(.black)
                                        
                    
                }
                .onAppear(perform: {

                })
                .padding()
//                .background(.)
                .cornerRadius(10)
                
//                .shadow(color:.secondary,radius: 2)
                
                Button {
                    print("clicked")
                    print(radeemSys.radeemList)
                    if !status{
                        for i in radeemSys.radeemList{
                            print(i)
                            if i.offerCode == data.offerCode{
                                print(i.offer)
                                print(data.title)
                                status = true
                            }
                            
                        }
                        if !status{
                            radeemSys.saveRadeem(offername: data.title, status: true,offerCode: data.offerCode)
                            sheetOpen = true
                            status = true
                            
                        }
                    }
                    

                } label: {
                    HStack{
                        Spacer()
                        Text(status ? "Already Used":"Use Now")
                            .font(.title2.bold())
                            .foregroundStyle(Color.white)
                        Spacer()
                            
                    }
                    
                    
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(LinearGradient(colors:status ? [.gray,.gray]: [.red,.blue], startPoint: .topTrailing, endPoint: .bottomLeading))
                    .cornerRadius(10)
                    .padding()
                    

                }
                
                .disabled(status)
                
            }
        }
        .sheet(isPresented: $sheetOpen, content: {
            Text("This is View for used")
            Text(data.coupanCode)
        })
        .onAppear {
//            print("data fetched")
            
            radeemSys.fetchRadeem()
            
            
            
        }
    }
}

#Preview {
    offerDetailView(data: Offer(email: "Sukhnam", title: "$20 Bonus", image: UIImage(named: "logo")!, description: "This is the descriip",coupanCode: "34hd",offerCode: "345", expiry: Date()))
}
