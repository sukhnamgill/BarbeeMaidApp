//
//  MovingServiceView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-30.
//


import SwiftUI

struct MovingServiceView: View {

    @State private var pickupAddress = ""
    @State private var dropoffAddress = ""
    let tomorrow = Calendar.current.date(
        byAdding: .day,
        value: 1,
        to: Date()
    ) ?? Date()

//    @State private var phoneNumber = ""
    @State private var selectedCity = "Charlottetown"
    @State private var selectedCity2 = "Charlottetown"
    @State private var movingDate = Date()
    @AppStorage("phone") var phoneNumber: String = ""
    @AppStorage("address") var address: String = ""

    @State private var propertyType = "Apartment"

    @State var inventoryDetails = ""
    @State private var notes = ""
    @State var open:Bool = false
    var title:String = "Moving Service"
    var subtitle:String = "Professional Relocation Solutions"
    var imagename:String = "truck.box.fill"
    var propertyTypes = [
        "Apartment",
        "House",
        "Condominium",
        "Office",
        "Storage Unit"
    ]

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(spacing: 20) {

                    // MARK: HEADER

                    VStack(spacing: 12) {

                        Image(systemName: imagename)
                            .font(.system(size: 60))
                            .foregroundStyle(.white)

                        Text(title)
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)

                        Text(subtitle)
                            .foregroundStyle(.white.opacity(0.9))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 40)
                    .background(
                        LinearGradient(
                            colors: [.blue, .indigo],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(
                        RoundedRectangle(cornerRadius: 30)
                    )

                    // MARK: PICKUP

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Pickup Location",
                                systemImage: "location.fill"
                            )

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

                    // MARK: DROPOFF

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Destination Address",
                                systemImage: "mappin.and.ellipse"
                            )

                            TextField(
                                "Enter destination address",
                                text: $dropoffAddress
                            )
                            .textFieldStyle(.roundedBorder)
                            
                            Picker("City", selection: $selectedCity2) {
                                Text("Charlottetown, Canada").tag("Charlottetown")
                                Text("Stratford,Canada").tag("Stratford")
                                Text("Cornwall, Canada").tag("Cornwall")
                            }
                            .pickerStyle(.menu)

                        }
                    }

                    // MARK: CONTACT

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Contact Number",
                                systemImage: "phone.fill"
                            )

                            TextField(
                                "Enter phone number",
                                text: $phoneNumber
                            )
                            .keyboardType(.phonePad)
                            .textFieldStyle(.roundedBorder)
                            Text(phoneNumber.count == 10 ? "" : "Please enter a valid phone number.")
                                .font(.caption.bold())
                                .foregroundStyle(Color .red)
                            Text("Our Team will contact you to verify your order details and reaches to you or for new update and new offers we can notify you.")
                                .font(Font.caption.bold())
                                .foregroundStyle(Color .secondary.opacity(0.7))

                        }
                    }

                    // MARK: DATE

                    CardView {

                        DatePicker(
                            "Preferred Moving Date",
                            selection: $movingDate,
                            in: tomorrow...,
                            displayedComponents: .date
                        )
                    }

                    // MARK: PROPERTY

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Property Type",
                                systemImage: "building.2.fill"
                            )

                            Picker(
                                "Property Type",
                                selection: $propertyType
                            ) {

                                ForEach(
                                    propertyTypes,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }
                    }

                    // MARK: INVENTORY

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Inventory Overview",
                                systemImage: "shippingbox.fill"
                            )

                            TextField(
                                "Example: 2 beds, sofa, dining table, 15 boxes...",
                                text: $inventoryDetails,
                                axis: .vertical
                            )
                            .lineLimit(5)
                            .textFieldStyle(.roundedBorder)
                        }
                    }

                    // MARK: NOTES

                    CardView {

                        VStack(alignment: .leading) {

                            Label(
                                "Additional Information",
                                systemImage: "note.text"
                            )

                            TextField(
                                "Stairs, elevator access, fragile items, etc.",
                                text: $notes,
                                axis: .vertical
                            )
                            .lineLimit(5)
                            .textFieldStyle(.roundedBorder)
                        }
                    }

                    // MARK: TERMS

                    CardView {

                        VStack(
                            alignment: .leading,
                            spacing: 10
                        ) {

                            Label(
                                "Assessment & Quotation Process",
                                systemImage: "doc.text.fill"
                            )
                            .font(.headline)

                            Text("""
After submitting your moving request, our relocation team will review the information provided, including pickup and destination locations, inventory volume, accessibility requirements, and any special handling requests.

A moving specialist will contact you to discuss your requirements and provide a customized quotation based on the scope of the move.

Submitting a request does not constitute a confirmed booking and no charges will be applied until service details are finalized and approved.
""")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        }
                    }

                    // MARK: BUTTON

                    Button {

                        print("Moving Request Submitted")
                        open = true

                    } label: {

                        HStack {

                            Image(systemName: "truck.box.fill")

                            Text("Request Moving Assessment")
                                .fontWeight(.semibold)
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(pickupAddress.isEmpty || dropoffAddress.isEmpty || phoneNumber.count != 10 || inventoryDetails.isEmpty || notes.isEmpty ? .gray : .blue)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 16
                            )
                        )
                    }
                    .disabled(pickupAddress.isEmpty || dropoffAddress.isEmpty || phoneNumber.count != 10  || inventoryDetails.isEmpty || notes.isEmpty)

                }
                .padding()
            }
            .background(
                Color(.systemGroupedBackground)
            )
            .navigationDestination(isPresented:$open, destination: {PaymentGate(data: DataModel(name: "Sukhnam", address: "", phone_num: phoneNumber, email: "thisemail@gmail.com", date: Date(), isCompleted: false, amount:0 , notes: "Notes:- \(notes) \nInventary Deatils:\(inventoryDetails)", appointmentdate:movingDate, title: title, hours: 0, homeaddress: "", pricePH: 0, numChild: nil, ageChild: nil, servicetype: propertyType, phone_babysitter: nil, loads: nil, pickup: "\(pickupAddress) | City:\(selectedCity)", dropoff: "\(dropoffAddress) | City:\(selectedCity)"))})

            .navigationTitle("Moving Request")
            .navigationBarTitleDisplayMode(.inline)
        }
        
    }
}

struct CardViewx<Content: View>: View {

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
            .background(.white)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 20
                )
            )
            .shadow(
                color: .black.opacity(0.06),
                radius: 8,
                y: 4
            )
    }
}

#Preview{
    MovingServiceView()
}
