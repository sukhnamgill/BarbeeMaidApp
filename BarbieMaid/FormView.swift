import SwiftUI

struct FormView: View {
    @Environment(\.dismiss)  var dismiss
    @AppStorage("name") private var name = ""
    @AppStorage("email") private var email = ""
    @AppStorage("phone") private var phone = ""
    @AppStorage("address") private var address = ""
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @AppStorage("gotohome") var gotohome: Bool = false

    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        email.contains("@") &&
        email.contains(".") &&
        phone.count >= 10 &&
        !address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                // Header
                VStack(spacing: 10) {

                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 70))
                        .foregroundStyle(.blue)

                    Text("Complete Your Profile")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Please provide your details to continue.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top)

                Form {

                    Section {

                        // Name
                        LabeledContent {

                            TextField("Enter your full name", text: $name)
                                .textInputAutocapitalization(.words)

                        } label: {

                            Label("Full Name", systemImage: "person.fill")
                        }

                        // Email
                        LabeledContent {

                            TextField("example@email.com", text: $email)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)

                        } label: {

                            Label("Email", systemImage: "envelope.fill")
                        }

                        // Phone
                        LabeledContent {

                            TextField("9876543210", text: $phone)
                                .keyboardType(.numberPad)
                                .onChange(of: phone) { _, newValue in
                                    phone = String(
                                        newValue.filter(\.isNumber)
                                            .prefix(10)
                                    )
                                }

                        } label: {

                            Label("Phone", systemImage: "phone.fill")
                        }

                        // Address
                        LabeledContent {

                            TextField("Enter your address", text: $address)

                        } label: {

                            Label("Address", systemImage: "house.fill")
                        }

                    } header: {

                        Label(
                            "Personal Information",
                            systemImage: "person.text.rectangle"
                        )
                    }
                }

                Spacer()

                Button {

                    isLoggedIn = true
                    dismiss()

                } label: {

                    HStack(spacing: 10) {

                        Text("Continue")

                        Image(systemName: "arrow.right.circle.fill")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        isValid
                        ? Color.blue
                        : Color.gray.opacity(0.5)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(!isValid)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FormView()
}
