//
//  BabysitterBookingView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-30.
//

import SwiftUI

struct BabysitterBookingView: View {
    let tomorrow = Calendar.current.date(
        byAdding: .day,
        value: 1,
        to: Date()
    ) ?? Date()

    @State private var childrenCount = 1
    @State private var childAges = ""
    @State private var selectedCity = "Charlottetown"
    
    @State private var serviceType = "Regular"

    @State private var address = ""
    @State private var phoneNumber = ""
    @State private var emergencyContact = ""

    @State private var instructions = ""

    @State private var startDate = Date()

    @State private var hours = 4
    @State var open:Bool = false

    let services = [
        "Regular",
        "Evening",
        "Overnight",
        "Emergency"
    ]

    let hourlyRate = 35.99

    var subtotal: Double {
        Double(hours) * hourlyRate
    }

    var serviceFee: Double {
        5
    }

    var tax: Double {
        subtotal * 0.15
    }

    var total: Double {
        subtotal + tax + serviceFee
    }

    var body: some View {

        NavigationStack {

            ZStack {

                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {

                    VStack(spacing: 20) {

                        // MARK: HEADER

                        VStack(spacing: 15) {

                            ZStack {

                                Circle()
                                    .fill(.white.opacity(0.2))
                                    .frame(width: 90, height: 90)

                                Image(systemName: "figure.and.child.holdinghands")
                                    .font(.system(size: 42))
                                    .foregroundStyle(.white)
                            }

                            Text("Babysitter Service")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)

                            Text("Trusted care for your little ones")
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                        .background(
                            LinearGradient(
                                colors: [.pink, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 30
                            )
                        )

                        // MARK: CHILDREN INFO

                        CardViews {

                            VStack(alignment: .leading, spacing: 15) {

                                Label(
                                    "Children Information",
                                    systemImage: "person.2.fill"
                                )
                                .font(.headline)

                                Stepper(
                                    "\(childrenCount) Child\(childrenCount > 1 ? "ren" : "")",
                                    value: $childrenCount,
                                    in: 1...10
                                )

                                TextField(
                                    "Child ages (e.g. 2, 5, 8)",
                                    text: $childAges
                                )
                                .textFieldStyle(.roundedBorder)
                            }
                        }

                        // MARK: SERVICE TYPE

                        CardViews {

                            VStack(alignment: .leading) {

                                Label(
                                    "Service Type",
                                    systemImage: "shield.checkered"
                                )
                                .font(.headline)

                                Picker(
                                    "Service",
                                    selection: $serviceType
                                ) {

                                    ForEach(
                                        services,
                                        id: \.self
                                    ) {
                                        Text($0)
                                    }
                                }
                                .pickerStyle(.segmented)
                            }
                        }

                        // MARK: HOURS

                        CardViews {

                            VStack(alignment: .leading, spacing: 15) {

                                Label(
                                    "Duration",
                                    systemImage: "clock.fill"
                                )
                                .font(.headline)

                                Stepper(
                                    "\(hours) Hours",
                                    value: $hours,
                                    in: 1...24
                                )

                                Text(
                                    "$\(hourlyRate, specifier: "%.0f") / hour"
                                )
                                .foregroundStyle(.pink)
                            }
                        }

                        // MARK: DATE

                        CardViews {

                            DatePicker(
                                "Start Date & Time",
                                selection: $startDate,
                                in: tomorrow...,
                                displayedComponents: [
                                    .date,
                                    .hourAndMinute
                                ]
                            )
                        }

                        // MARK: ADDRESS

                        CardViews {

                            VStack(alignment: .leading) {

                                Label(
                                    "Home Address",
                                    systemImage: "house.fill"
                                )
                                .font(.headline)

                                TextField(
                                    "Enter address",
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

                        // MARK: CONTACT

                        CardViews {

                            VStack(alignment: .leading, spacing: 15) {

                                Label(
                                    "Parent Contact",
                                    systemImage: "phone.fill"
                                )
                                .font(.headline)

                                TextField(
                                    "Phone Number",
                                    text: $phoneNumber
                                )
                                .textFieldStyle(.roundedBorder)
                                Text(phoneNumber.count == 10 ? "" : "Please enter a valid phone number.")
                                    .font(.caption.bold())
                                    .foregroundStyle(Color .red)

                                TextField(
                                    "Emergency Contact (Optional ?)",
                                    text: $emergencyContact
                                )
                                .textFieldStyle(.roundedBorder)
                                Text("Please Provide Emergency phone number to contact you in case of any emergency.")
                                    .font(Font.caption.bold())
                                    .foregroundStyle(Color .secondary.opacity(0.7))

                            }
                        }

                        // MARK: NOTES

                        CardViews {

                            VStack(alignment: .leading) {

                                Label(
                                    "Special Instructions",
                                    systemImage: "heart.text.square.fill"
                                )
                                .font(.headline)

                                TextField(
                                    "Allergies, bedtime routine, medications...",
                                    text: $instructions,
                                    axis: .vertical
                                )
                                .lineLimit(5)
                                .textFieldStyle(.roundedBorder)
                            }
                        }

                        // MARK: SUMMARY

                        CardViews {

                            VStack(spacing: 15) {

                                Text("Booking Summary")
                                    .font(.headline)

                                summaryRow(
                                    "Babysitting Charges",
                                    subtotal
                                )

                                summaryRow(
                                    "Service Fee",
                                    serviceFee
                                )

                                summaryRow(
                                    "Tax",
                                    tax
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

                            print("Babysitter Booked")
                            open = true

                        } label: {

                            HStack {

                                Image(systemName: "checkmark.circle.fill")

                                Text("Book Babysitter")
                                    .fontWeight(.bold)
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: childAges.isEmpty || address.isEmpty || phoneNumber.count != 10  || instructions.isEmpty ? [.gray , .gray] : [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 18
                                )
                            )
                        }
                        .disabled(childAges.isEmpty || address.isEmpty || phoneNumber.count != 10 || instructions.isEmpty)
                        
                    }
                    .padding()
                }
            }
            .navigationTitle("Booking")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $open, destination: {PaymentGate(data: DataModel(name: "Sukhnam", address: address, phone_num: "", email: "thisemail@gmail.com", date: Date(), isCompleted: false, amount: total, notes: instructions, appointmentdate:startDate, title: "Babby Sitting", hours: hours, homeaddress: "\(address)|:City\(selectedCity)", pricePH: hourlyRate, numChild: childrenCount, ageChild: Int(childAges), servicetype: serviceType, phone_babysitter: [phoneNumber, emergencyContact], loads: 0, pickup: "", dropoff: ""))})

        }
    }

    func summaryRow(
        _ title: String,
        _ value: Double
    ) -> some View {

        HStack {

            Text(title)

            Spacer()

            Text(
                "$\(value, specifier: "%.2f")"
            )
        }
    }
}

struct CardViews<Content: View>: View {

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
    BabysitterBookingView()
}
