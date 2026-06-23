//
//  EditProfileView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-06-11.
//

import SwiftUI
import Foundation
struct EditProfileView: View {

    @EnvironmentObject var db: DatabaseConnection

    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("guest") var guest: Bool = false
    @AppStorage("name") var name: String = ""
    @AppStorage("email") var email: String = ""
    @AppStorage("phone") var phone: String = ""
    @AppStorage("address") var address: String = ""
    @State var namex = ""
    @State var emailx = ""
    @State var phonex = ""
    @State var addressx = ""
    

    @Environment(\.dismiss) var dismiss

    @State private var showSaved = false

    // Validation
    var isValid: Bool {
        !namex.trimmingCharacters(in: .whitespaces).isEmpty &&
        emailx.contains("@") &&
        emailx.contains(".") &&
        phonex.count >= 10 &&
        !addressx.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(spacing: 20) {

                    // HEADER
                    VStack(spacing: 10) {

                        Image(systemName: "person.crop.circle.fill.badge.checkmark")
                            .font(.system(size: 70))
                            .foregroundStyle(.blue)

                        Text("Edit Profile")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text("Update your personal information")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .onAppear{
                        namex = name
                        phonex = phone
                        emailx = email
                        addressx = address
                    }
                    .padding(.top)

                    // FORM CARD
                    VStack(spacing: 16) {

                        // NAME
                        field(
                            title: "Full Name",
                            icon: "person.fill",
                            text: $namex,
                            placeholder: "Enter your name"
                        )

                        Divider()

                        // EMAIL
                        field(
                            title: "Email",
                            icon: "envelope.fill",
                            text: $emailx,
                            placeholder: "example@email.com"
                        )
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                        Divider()

                        // PHONE
                        field(
                            title: "Phone",
                            icon: "phone.fill",
                            text: $phonex,
                            placeholder: "9876543210"
                        )
                        .keyboardType(.numberPad)
                        .onChange(of: phone) { _, newValue in
                            phone = String(newValue.filter(\.isNumber).prefix(10))
                        }

                        Divider()

                        // ADDRESS
                        field(
                            title: "Address",
                            icon: "house.fill",
                            text: $addressx,
                            placeholder: "Enter your address"
                        )
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(18)
                    .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 5)
                    .padding(.horizontal)

                    // SAVE BUTTON
                    Button {
                        name = namex
                        email = emailx
                        phone = phonex
                        address = addressx

                        showSaved = true
//                        dismiss()

                    } label: {

                        Text("Save Changes")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isValid ? Color.blue : Color.gray.opacity(0.4))
                            .foregroundColor(.white)
                            .cornerRadius(14)
                            .padding(.horizontal)
                    }
                    .disabled(!isValid)

                    Spacer(minLength: 30)
                }
            }
            .navigationTitle("Profile Settings")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Updated Successfully", isPresented: $showSaved) {
                Button("OK", role: .cancel) {
                    dismiss()
                }
            }
        }
    }

    // Reusable Field UI
    @ViewBuilder
    func field(title: String, icon: String, text: Binding<String>, placeholder: String) -> some View {

        VStack(alignment: .leading, spacing: 6) {

            Label(title, systemImage: icon)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            TextField(placeholder, text: text)
                .padding(10)
                .background(Color(.systemGray6))
                .cornerRadius(10)
        }
    }
}
#Preview{
    EditProfileView()
}
