//
//  OpenView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-19.
//

//
//  OpenView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-31.
//

import SwiftUI

struct OpenView: View {

    let details: DataModel

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                // MARK: HEADER

                VStack(spacing: 12) {

                    Image(
                        systemName: details.isCompleted
                        ? "checkmark.seal.fill"
                        : "clock.badge.fill"
                    )
                    .font(.system(size: 60))
                    .foregroundStyle(
                        details.isCompleted
                        ? .green
                        : .orange
                    )

                    Text(details.title.isEmpty ? "Service Order" : details.title)
                        .font(.title2.bold())

                    Text(details.name)
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    Text(
                        details.isCompleted
                        ? "Completed"
                        : "Pending"
                    )
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        details.isCompleted
                        ? Color.green.opacity(0.15)
                        : Color.orange.opacity(0.15)
                    )
                    .clipShape(Capsule())
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: 25
                    )
                )

                // MARK: ORDER DETAILS

                if !details.visibleFields.isEmpty {

                    VStack(
                        alignment: .leading,
                        spacing: 18
                    ) {

                        Text("Order Details")
                            .font(.title3.bold())

                        ForEach(details.visibleFields) { field in

                            DetailRow(
                                icon: field.icon,
                                title: field.title,
                                value: field.value
                            )

                            if field.id != details.visibleFields.last?.id {
                                Divider()
                            }
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 25
                        )
                    )
                }

                // MARK: NOTES

                if !details.notes
                    .trimmingCharacters(
                        in: .whitespacesAndNewlines
                    )
                    .isEmpty {

                    VStack(
                        alignment: .leading,
                        spacing: 12
                    ) {

                        Text("Notes")
                            .font(.title3.bold())

                        Text(details.notes)
                            .foregroundStyle(.secondary)
                    }
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 25
                        )
                    )
                }
            }
            .padding()
        }
        .background(
            Color(.systemGroupedBackground)
        )
        .navigationTitle("Order Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - INFO FIELD

struct InfoField: Identifiable {

    let id = UUID()
    let icon: String
    let title: String
    let value: String
}

// MARK: - DATA MODEL EXTENSION

extension DataModel {

    var visibleFields: [InfoField] {

        var fields: [InfoField] = []

        func add(
            icon: String,
            title: String,
            value: String?
        ) {

            guard let value else { return }

            let cleaned = value.trimmingCharacters(
                in: .whitespacesAndNewlines
            )

            guard !cleaned.isEmpty else { return }

            fields.append(
                InfoField(
                    icon: icon,
                    title: title,
                    value: cleaned
                )
            )
        }

        // Customer

        add(
            icon: "person.fill",
            title: "Customer Name",
            value: name
        )

        add(
            icon: "phone.fill",
            title: "Phone Number",
            value: phone_num
        )

        add(
            icon: "envelope.fill",
            title: "Email",
            value: email
        )

        add(
            icon: "location.fill",
            title: "Address",
            value: address
        )

        add(
            icon: "house.fill",
            title: "Home Address",
            value: homeaddress
        )

        // Service

        add(
            icon: "briefcase.fill",
            title: "Service",
            value: title
        )

        add(
            icon: "person.2.fill",
            title: "Service Type",
            value: servicetype
        )

        // Appointment

        add(
            icon: "calendar",
            title: "Appointment",
            value: appointmentdate.formatted(
                date: .abbreviated,
                time: .shortened
            )
        )

        // Amount

        if amount > 0 {

            add(
                icon: "indianrupeesign.circle.fill",
                title: "Amount",
                value: "$\(String(format: "%.2f", amount))"
            )
        }

        // Hours

        if hours > 0 {

            add(
                icon: "clock.fill",
                title: "Hours",
                value: "\(hours)"
            )
        }

        // Price Per Hour

        if pricePH > 0 {

            add(
                icon: "creditcard.fill",
                title: "Price / Hour",
                value: "$\(String(format: "%.2f", pricePH))"
            )
        }

        // Babysitting

        if let numChild,
           numChild > 0 {

            add(
                icon: "figure.and.child.holdinghands",
                title: "Number of Children",
                value: "\(numChild)"
            )
        }

        if let ageChild,
           ageChild > 0 {

            add(
                icon: "birthday.cake.fill",
                title: "Child Age",
                value: "\(ageChild)"
            )
        }

        if let phone_babysitter,
           !phone_babysitter.isEmpty {

            add(
                icon: "phone.connection.fill",
                title: "Babysitter Contacts",
                value: phone_babysitter.joined(separator: ", ")
            )
        }

        // Laundry / Moving

        if let loads,
           loads > 0 {

            add(
                icon: "shippingbox.fill",
                title: "Loads",
                value: "\(loads)"
            )
        }

        add(
            icon: "arrow.up.circle.fill",
            title: "Pickup Location",
            value: pickup
        )

        add(
            icon: "arrow.down.circle.fill",
            title: "Dropoff Location",
            value: dropoff
        )

        return fields
    }
}

// MARK: - DETAIL ROW

struct DetailRow: View {

    let icon: String
    let title: String
    let value: String

    var body: some View {

        HStack(alignment: .top, spacing: 15) {

            Image(systemName: icon)
                .foregroundStyle(.blue)
                .frame(width: 28)

            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.body.weight(.medium))
            }

            Spacer()
        }
    }
}
#Preview {
    
    OpenView(
        details: DataModel(name: "Sukhnam", address: "Badhni", phone_num: "24232324", email: "thisemail@gmail.com", date: Date(), isCompleted: true, amount: 65, notes: "this is note", appointmentdate:Date(), title: "Laundary Service", hours: 6, homeaddress: "badhni moga", pricePH: 56.89, numChild: 2, ageChild: 10, servicetype: "Laundry", phone_babysitter: nil, loads: 1, pickup: "badhni", dropoff: "badhni")    )
}
