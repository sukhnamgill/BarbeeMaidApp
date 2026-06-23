//
//  PaymentGate.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-15.
//

import SwiftUI

struct PaymentGate: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var db: DatabaseConnection
    // data getting from the anoother views
    var data:DataModel
    // App Storage Data
    @AppStorage("email") private var email = ""
    @AppStorage("name") var name: String = ""
    @AppStorage("userEmail") var userEmail: String = ""
    @AppStorage("phone") var phone: String = ""
//    @AppStorage("address") var address: String = ""
    @AppStorage("isLoggedIn") var islogin: Bool = false
    // Private Data useddin the  App to handle the Events
    @State var alert :Bool = false
    @State var isOrderSent:Bool = false
    @State var isDetail:Bool = false
    @State var message:String = ""
    var servicelist:Set<String> = []
    
    var body: some View {
        Spacer()
        
        VStack{
            Image(systemName: data.amount > 0 ? "dollarsign.ring" : "phone.fill.badge.checkmark")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundStyle(data.amount > 0 ? Color .green : Color .blue)
            Text(data.amount > 0 ? "Your Bill is" : "")
                .font(.title.bold())
            Text(data.amount > 0 ? "$\(String(format: "%.2f",data.amount))" : "Bill Will be discussed on the call")
                .font(.largeTitle.bold())
        }
        .padding(10)
        Text(data.amount > 0 ? "The 15% HST in included in total bill, The payment can be done by card or by cash at the completion of service.": "You will be recieve a call shortly to discuss the bill and other details of services")
            .font(.caption)
            .padding(20)
            .background(.ultraThinMaterial)
            .cornerRadius(10)
        
            Spacer()
        Button("Submit Order"){
                        
                if islogin == false{
                    alert = true
                }
                else{
                    print("pay button is pressed")
                    db.savedata(data: DataModel(name: name, address: data.address, phone_num: data.phone_num, email: userEmail, date: Date(), isCompleted: false, amount: data.amount, notes: data.notes, appointmentdate:data.appointmentdate, title: data.title, hours: data.hours, homeaddress:data.homeaddress, pricePH: data.pricePH, numChild: data.numChild, ageChild: data.ageChild, servicetype: data.servicetype, phone_babysitter: data.phone_babysitter, loads: data.loads, pickup: data.pickup, dropoff: data.dropoff))

                    isOrderSent = true
//                    isdismissed = true

                }
        }
        .alert("To Place an order, you have to Login", isPresented: $alert) {

                    Button("OK", role: .cancel) {
                    
                    }

                } message: {

                    Text("You have to Login first to Place an order ;Go to Profile Menu ,Scroll the screen and click on Login button")

                }
        .alert("Order is Placed Sucessfully", isPresented: $isOrderSent) {
                    
                    Button("OK", role: .cancel) {
                        dismiss()
                    }

                } message: {

                    Text("Your order is sent sucessfully , our team will contact you soonly")

                }
            .alert("Fill Details", isPresented:$isDetail) {
                            
                            Button("OK", role: .cancel) { }

                        } message: {

                            Text("go to profile and fill details first to place an order")

                        }



        .padding(20)
        .font(Font.title2.bold())
        .background(Color .pink)
        .foregroundColor(.white)
        .cornerRadius(10)
        Spacer()
    }
}

#Preview {
    PaymentGate(data: DataModel(name: "Sukhnam", address: "Badhni", phone_num: "24232324", email: "thisemail@gmail.com", date: Date(), isCompleted: true, amount: 2, notes: "this is note", appointmentdate:Date(), title: "Laundart", hours: 6, homeaddress: "badhni moga", pricePH: 56.89, numChild: 2, ageChild: 10, servicetype: "Laundry", phone_babysitter: ["1234567890", "0987654321"], loads: 1, pickup: "badhni", dropoff: "badhni"))
}
