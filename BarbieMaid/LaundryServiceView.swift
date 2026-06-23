//
//  LaundryServiceView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-30.
//

import SwiftUI

struct LaundryServiceView: View {
    let tomorrow = Calendar.current.date(
        byAdding: .day,
        value: 1,
        to: Date()
    ) ?? Date()


    @State private var loads = 1
    @State private var pickupAddress = ""
    @State private var dropoffAddress = ""
//    @State private var phoneNumber = ""
    @State private var selectedCity = "Charlottetown"
    @State private var selectedCity2 = "Charlottetown"
    @State private var instructions = ""
    @AppStorage("phone") var phoneNumber: String = ""
    @AppStorage("address") var address: String = ""

    
    @State var open:Bool = false

    @State private var pickupDate = Date()

    let pricePerLoad = 24.99
    let deliveryFee = 5.0
    let taxRate = 0.15

    var subtotal: Double {
        Double(loads) * pricePerLoad
    }

    var tax: Double {
        subtotal * taxRate
    }

    var total: Double {
        subtotal + tax + deliveryFee
    }

    var body: some View {

        NavigationStack {

            ZStack {

                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {

                    VStack(spacing: 20) {

                        // MARK: HEADER

                        VStack(spacing: 12) {

                            Image(systemName: "washer.fill")
                                .font(.system(size: 60))
                                .foregroundStyle(.blue)

                            Text("Laundry Service")
                                .font(.largeTitle.bold())

                            Text("Wash • Dry • Fold • Delivery")
                                .foregroundStyle(.secondary)
                        }
                        .padding(.top)

                        // MARK: LOADS

                        CardView {

                            VStack(alignment: .leading, spacing: 15) {

                                Label("Laundry Loads",
                                      systemImage: "basket.fill")

                                Stepper(
                                    "\(loads) Load\(loads > 1 ? "s" : "")",
                                    value: $loads,
                                    in: 1...20
                                )

                                Text("$\(pricePerLoad, specifier: "%.2f") per load")
                                    .foregroundStyle(.blue)
                            }
                        }

                        // MARK: PICKUP ADDRESS

                        CardView {

                            VStack(alignment: .leading) {

                                Label("Pickup Address",
                                      systemImage: "location.fill")

                                TextField(
                                    "Enter pickup address",
                                    text: $pickupAddress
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

                        // MARK: DROP ADDRESS

                        CardView {

                            VStack(alignment: .leading) {

                                Label("Drop-off Address",
                                      systemImage: "house.fill")

                                TextField(
                                    "Enter drop-off address",
                                    text: $dropoffAddress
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

                        // MARK: PHONE

                        CardView {

                            VStack(alignment: .leading) {

                                Label("Phone Number",
                                      systemImage: "phone.fill")

                                TextField(
                                    "Enter phone number",
                                    text: $phoneNumber
                                )
                                .keyboardType(.phonePad)
                                .textFieldStyle(.roundedBorder)
                                Text(phoneNumber.count == 10 ? "" : "Please enter a valid phone number.")
                                    .font(.caption.bold())
                                    .foregroundStyle(Color .red)
                                Text("Enter the Phone Number, Our Team will contact you to verify your details and reaches to you or for new update and new offers.")
                                    .font(Font.caption.bold())
                                    .foregroundStyle(Color .secondary.opacity(0.7))

                            }
                        }

                        // MARK: DATE

                        CardView {

                            DatePicker(
                                "Pickup Date & Time",
                                selection: $pickupDate,
                                in: tomorrow...,
                                displayedComponents: [
                                    .date]
                            )
                        }

                        // MARK: NOTES

                        CardView {

                            VStack(alignment: .leading) {

                                Label(
                                    "Special Instructions",
                                    systemImage: "note.text"
                                )

                                TextField(
                                    "Any notes for our team?",
                                    text: $instructions,
                                    axis: .vertical
                                )
                                .lineLimit(4)
                                .textFieldStyle(.roundedBorder)
                            }
                        }

                        // MARK: BILL SUMMARY

                        CardView {

                            VStack(spacing: 15) {

                                Text("Bill Summary")
                                    .font(.headline)

                                summaryRow(
                                    title: "Laundry Charges",
                                    amount: subtotal
                                )

                                summaryRow(
                                    title: "Delivery Fee",
                                    amount: deliveryFee
                                )

                                summaryRow(
                                    title: "Tax (15%)",
                                    amount: tax
                                )

                                Divider()

                                HStack {

                                    Text("Total")
                                        .font(.title3.bold())

                                    Spacer()

                                    Text(
                                        "$\(total, specifier: "%.2f")"
                                    )
                                    .font(.title2.bold())
                                    .foregroundStyle(.green)
                                }
                            }
                        }

                        // MARK: BUTTON

                        Button {

                            print("Laundry Pickup Scheduled")
                            open = true

                        } label: {

                            HStack {

                                Image(systemName: "truck.box.fill")

                                Text("Schedule Pickup")
                                    .fontWeight(.semibold)
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(pickupAddress.isEmpty || dropoffAddress.isEmpty || phoneNumber.count != 10  ?.gray :.blue)
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 18
                                )
                            )
                        }
                        .disabled(pickupAddress.isEmpty || dropoffAddress.isEmpty || phoneNumber.count != 10 )
                        .padding(.bottom)
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $open, destination: {PaymentGate(data: DataModel(name: "Sukhnam", address: "", phone_num: phoneNumber, email: "thisemail@gmail.com", date: Date(), isCompleted: false, amount: total, notes: instructions, appointmentdate:pickupDate, title: "Laundary Services", hours: 0, homeaddress: address, pricePH: pricePerLoad, numChild: nil, ageChild: nil, servicetype: "Laundry", phone_babysitter: nil, loads: loads, pickup: "\(pickupAddress) | City:\(selectedCity)", dropoff: "\(dropoffAddress) | City : \(selectedCity2)"))})
 
        }
    }

    func summaryRow(
        title: String,
        amount: Double
    ) -> some View {

        HStack {

            Text(title)

            Spacer()

            Text("$\(amount, specifier: "%.2f")")
        }
    }
}

// MARK: CARD

struct CardView<Content: View>: View {

    let content: Content

    init(
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
    }

    var body: some View {

        content
            .padding()
            .frame(maxWidth: .infinity)
            .background(.background)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 20
                )
            )
            .shadow(
                color: .black.opacity(0.08),
                radius: 10,
                y: 4
            )
    }
}

#Preview {
    LaundryServiceView()
}
