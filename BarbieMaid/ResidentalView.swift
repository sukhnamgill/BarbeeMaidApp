//
//  ResidentalView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-30.
//

import SwiftUI

struct ResidentialView: View {
    var title:String
    var imagename:String
    var subtitle:String
    var hourPrice:Double = 35.99
    let tomorrow = Calendar.current.date(
        byAdding: .day,
        value: 1,
        to: Date()
    ) ?? Date()

    @AppStorage("phone") var phone: String = ""
    @State var address: String = ""
    @State private var hours = 2
    @State private var selectedCity = "Charlottetown"
    @State private var note = ""
    @State var serviceDate = Date()
    @State var open: Bool = false

    let hourlyRate = 35.99

    var subtotal: Double {
        Double(hours) * hourPrice
    }

    var hst: Double {
        subtotal * 0.15
    }

    var total: Double {
        subtotal + hst
    }

    var body: some View {

        NavigationStack {
            

            ScrollView {

                VStack(spacing: 20) {

                    // MARK: Header

                    VStack(spacing: 10) {

                        Image(systemName: imagename)
                            .font(.system(size: 50))
                            .foregroundStyle(.blue)

                        Text(title)
                            .font(.largeTitle.bold())

                        Text(subtitle)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top)

                    // MARK: Hours Card

                    cardView {
                        VStack(alignment: .leading, spacing: 12) {

                            Label("Cleaning Duration",
                                  systemImage: "clock.fill")

                            Stepper(
                                "\(hours) Hours",
                                value: $hours,
                                in: 1...24
                            )

                            Text("$\(String(format:"%.2f", hourPrice)) × \(hours) hrs")
                                .font(.headline)
                                .foregroundStyle(.blue)
                        }
                    }

                    // MARK: Address

                    cardView {
                        VStack(alignment: .leading) {

                            Label("Address",
                                  systemImage: "location.fill")

                            TextField(
                                "Street Number 18",
                                text: $address
                            )
                            .textFieldStyle(.roundedBorder)
                            
                            Picker("City", selection: $selectedCity) {
                                Text("Charlottetown, Canada").tag("Charlottetown")
                                Text("Stratford,Canada").tag("Stratford")
                                Text("Cornwall, Canada").tag("Cornwall")
                            }
                            .pickerStyle(.menu)
                        }
                    }

                    // MARK: Phone

                    cardView {
                        VStack(alignment: .leading) {

                            Label("Phone Number",
                                  systemImage: "phone.fill")

                            TextField(
                                "Enter Phone Number",
                                text: $phone
                            )
                            .keyboardType(.phonePad)
                            .textFieldStyle(.roundedBorder)
                            Text(phone.count == 10 ? "" : "Please enter a valid phone number.")
                                .font(.caption.bold())
                                .foregroundStyle(Color .red)
                            Text("Our Team will contact you to verify your order details and reaches to you or for new update and new offers we can notify you.")
                                .font(Font.caption.bold())
                                .foregroundStyle(Color .secondary.opacity(0.7))
                        }
                    }

                    // MARK: Note

                    cardView {
                        VStack(alignment: .leading) {

                            Label("Special Instructions",
                                  systemImage: "note.text")

                            TextField(
                                "Any notes for cleaner...",
                                text: $note,
                                axis: .vertical
                            )
                            .textFieldStyle(.roundedBorder)
                        }
                    }

                    // MARK: Date

                    cardView {
                        DatePicker(
                            "Service Date",
                            selection: $serviceDate,
                            in: Date()...,
                            displayedComponents: [.date]
                        )
                    }

                    // MARK: Price Summary

                    cardView {

                        VStack(spacing: 15) {

                            Text("Price Summary")
                                .font(.headline)

                            priceRow(
                                title: "Subtotal",
                                value: subtotal
                            )

                            priceRow(
                                title: "HST (15%)",
                                value: hst
                            )

                            Divider()

                            HStack {

                                Text("Total")
                                    .font(.title3.bold())

                                Spacer()

                                Text("$\(total, specifier: "%.2f")")
                                    .font(.title2.bold())
                                    .foregroundStyle(.green)
                            }
                        }
                    }

                    // MARK: Button

                    Button {

                        print("Book Now")
                        open = true

                    } label: {

                        Text("Book Cleaning Service")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(phone.count != 10 || address.isEmpty ? .gray :.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .disabled(phone.count != 10 || address.isEmpty)
                    .padding(.top, 10)
                    


                }
                .padding()
                
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $open, destination: {PaymentGate(data: DataModel(name: "Sukhnam", address: address, phone_num: phone, email: "thisemail@gmail.com", date: Date(), isCompleted: false, amount: total, notes: note, appointmentdate:Date(), title: title, hours: hours, homeaddress: "\(address) | City :\(selectedCity)", pricePH:hourPrice, numChild: nil, ageChild: nil, servicetype: nil, phone_babysitter: nil, loads: nil, pickup: nil, dropoff: nil))})

                    }
                    
    }

    // MARK: Card

    @ViewBuilder
    func cardView<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {

        content()
            .padding()
            .frame(maxWidth: .infinity)
            .background(.background)
            .clipShape(
                RoundedRectangle(cornerRadius: 20)
            )
            .shadow(
                color: .black.opacity(0.05),
                radius: 10
            )
    }

    // MARK: Price Row
    // Time Setter
    

    func priceRow(
        title: String,
        value: Double
    ) -> some View {

        HStack {

            Text(title)

            Spacer()

            Text("$\(value, specifier: "%.2f")")
        }
    }
}


#Preview {
    ResidentialView(title: "Residential Cleaning", imagename: "house.fill", subtitle: "Professional Home Cleaning Services")
}
