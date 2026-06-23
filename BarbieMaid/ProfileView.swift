import SwiftUI

struct ProfileView: View {

    @EnvironmentObject var db: DatabaseConnection

    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("guest") var guest: Bool = false
    @AppStorage("name") var name: String = ""
    @AppStorage("userEmail") var email: String = ""
    @AppStorage("phone") var phone: String = ""
    @AppStorage("address") var address: String = ""
    @AppStorage("email") var userEmail: String = ""
    

    @State var showalert: Bool = false

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(spacing: 20) {

                    // MARK: - Profile Header Card
                    VStack(spacing: 12) {

                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 80))
                            .foregroundStyle(.blue)

                        Text(name.isEmpty ? "Your Name" : name)
                            .font(.title2)
                            .fontWeight(.bold)

                        Text(email.isEmpty ? "your@email.com" : email)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)
                    
                    Spacer()
                    AboutView()

                    if isLoggedIn {

                        VStack(spacing: 12) {

                            // Logout Button
                            Button {

                                isLoggedIn = false
                                guest = false
//                                email = ""
                                phone = ""

                            } label: {

                                Label("Logout", systemImage: "arrow.backward.circle.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.orange.opacity(0.15))
                                    .foregroundStyle(.orange)
                                    .cornerRadius(14)
                            }

                            // Delete Button
                            Button {

                                showalert = true

                            } label: {

                                Label("Delete Account", systemImage: "trash.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.red.opacity(0.12))
                                    .foregroundStyle(.red)
                                    .cornerRadius(14)
                            }
                        }
                        .padding(.horizontal)

                        .alert("Erase & Delete Everything", isPresented: $showalert) {

                            Button("Cancel", role: .cancel) { }

                            Button("Delete", role: .destructive) {

                                db.deleteAllRecords { result in
                                    switch result {
                                    case .success:
                                        print("Deleted successfully")

                                    case .failure:
                                        print("Delete failed")
                                    }
                                }

//                                name = ""
//                                email = ""
                                phone = ""
                                isLoggedIn = false
                                guest = false
//                                userEmail = ""
                            }

                        } message: {

                            Text("This action would delete the Account and Erase Data For Permanently. Are you sure?")
                        }

                    } else {

                        NavigationLink {

                            LoginView()

                        } label: {

                            Label("Login to Continue", systemImage: "person.fill.checkmark")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(14)
                                .padding(.horizontal)
                        }
                    }

                    Spacer(minLength: 30)
                }
                .padding(.top)
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
#Preview {
    ProfileView(isLoggedIn: true)
}
