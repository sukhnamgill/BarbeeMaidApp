// =========================// =========================
// File 1: LoginView.swift
// =========================

import SwiftUI
import AuthenticationServices
import FirebaseAuth
import GoogleSignIn
import FirebaseCore

struct LoginView: View {
    @AppStorage("appleUsers") private var appleUsersData: Data = Data()
    @Environment(\.dismiss)  var dismiss
    @AppStorage("name") var name: String = ""
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("guest") var guest: Bool = false
    @AppStorage("gotohome") var gotohome: Bool = false

    @State var read: Bool = false
    
    // Store user email
    @AppStorage("userEmail") var userEmail: String = ""
    
    var body: some View {
        NavigationStack{
            
            VStack(spacing: 30) {
                
                Spacer()
                
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 140, height: 140)
//                    .padding(.top)
                    .cornerRadius(20)

                
                VStack{
                    ScrollView {
                        Text("Terms and Conditions for Barbeemaids Application")
                            .foregroundStyle(Color .blue)
                        
                        Text("""
Last Updated: 15 June 2026

1. Acceptance of Terms

By downloading, accessing, or using the Barbeemaids mobile application (the "App"), you agree to be bound by these Terms and Conditions ("Terms"). If you do not agree to these Terms, you may not use the App. The App is owned and operated by Barbeemaids ("Company," "we," "us," or "our").

2. Nature of the Service

The Barbeemaids App provides a digital platform that connects individuals seeking services ("Users" or "Customers") with independent individuals or entities providing those services ("Service Providers"). Services available through the App include, but are not limited to, mobile laundry, babysitting, commercial and residential cleaning, moving services, and junk removal.

2.1 Marketplace Facilitator:

Barbeemaids is exclusively a technology platform and marketplace. We do not provide cleaning, laundry, moving, babysitting, or any other services directly. We do not employ the Service Providers.

2.2 No Guarantee:

While we strive to connect Customers with high-quality Service Providers, Barbeemaids does not guarantee the quality, safety, suitability, or legality of any services provided.

3. User Accounts

To use the App, you must register for an account. You agree to:

• Provide accurate, current, and complete information during registration.

• Maintain the security of your password and account credentials.

• Take full responsibility for all activities that occur under your account.

• Notify us immediately of any unauthorized use of your account.

You must be at least 18 years old to create an account and book services through the App.

4. Independent Contractor Status

Service Providers are independent contractors and not employees, partners, agents, or joint venturers of Barbeemaids.

• Service Providers are solely responsible for providing the equipment, supplies, and tools necessary to perform the booked services.

• Barbeemaids does not dictate the specific manner, method, or means by which Service Providers complete their tasks.

• Customers acknowledge that they are contracting directly with the Service Provider for the execution of the work.

5. Bookings, Payments, and Cancellations

5.1 Payment:
Payment method is offline, cash on complete service

5.2 Fees:

Barbeemaids may charge a service fee or commission for facilitating the transaction. All fees will be clearly displayed before a booking is confirmed.

5.3 Cancellations:

Users may cancel a booking subject to our manager contacts on email japmansingh786@gmail.com. Late cancellations may incur a fee to compensate the Service Provider for lost time.

6. Prohibited Conduct

Users and Service Providers agree not to:

• Use the App for any illegal, fraudulent, or unauthorized purpose.

• Harass, abuse, discriminate against, or harm any Customer, Service Provider, or Barbeemaids staff member.

• Attempt to bypass the App's payment system to pay for services outside the platform.

• Submit false reviews or misrepresent their identity or qualifications.

7. Disclaimers and Limitation of Liability

7.1 Disclaimer of Warranties:

The App and all connected services are provided on an "as is" and "as available" basis. Barbeemaids expressly disclaims all warranties, whether express or implied, including warranties of merchantability, fitness for a particular purpose, and non-infringement.

7.2 Limitation of Liability:

To the fullest extent permitted by applicable law, Barbeemaids shall not be liable for any indirect, incidental, special, consequential, or punitive damages, or any loss of profits, data, or goodwill, arising from:

• Your use of or inability to use the App.

• Any conduct, property damage, personal injury, or negligence of any Service Provider or Customer.

• Any interactions, disputes, or agreements between Customers and Service Providers.

Special Note on High-Risk Services:

Customers utilizing babysitting, moving, or heavy junk removal services do so at their own risk. It is the Customer's responsibility to verify any necessary licenses, certifications (e.g., CPR for babysitters), or insurance held by the independent Service Provider before the service commences.

8. Indemnification

You agree to indemnify, defend, and hold harmless Barbeemaids, its officers, directors, employees, and agents from and against any claims, liabilities, damages, losses, and expenses, including reasonable legal fees, arising out of or in any way connected with your violation of these Terms or your interactions with any other User or Service Provider.

9. Governing Law and Dispute Resolution

These Terms shall be governed by and construed in accordance with the laws of the Province of Prince Edward Island and the federal laws of Canada applicable therein, without regard to its conflict of law provisions. Any legal action or proceeding arising under these Terms will be brought exclusively in the courts located in Charlottetown, Prince Edward Island, and the parties hereby irrevocably consent to the personal jurisdiction and venue therein.

10. Modifications to the Terms

Barbeemaids reserves the right to modify these Terms at any time. We will notify users of significant changes by updating the "Last Updated" date at the top of this document or by sending an in-app notification. Continued use of the App after such changes constitutes acceptance of the new Terms.
11. Data Collection:

 Barbeemaids app collect the user's data for providing the services efficiently and accurately.

-Phone Number : App require the phone number for notify you to about the selected services and, in future , for notifying the new offers(eg. Discount offers , Weekend offer ) and updates about services

-Email address : we will notify you on email and send the new offers and updates to you about services.

-Address : Your address is require by app to provide you a services.
(Pickup address, dropoff address ,House address) need for laundary service, moving service and for another.

There is not third party involvement for access your privacy and personal imformation.You can anytime delete your data by delete your account.

12. Contact Information

If you have any questions about these Terms, please contact us at:

Email: [japmansingh786@gmail.com](mailto:japmansingh786@gmail.com)

Phone: 819 919 2373
"""
                        )
                        
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .multilineTextAlignment(.leading)
                        .font(.caption)
                        .padding()
                        .foregroundStyle(.gray)
                    }
                    Toggle(read ? "I agreed to the term & Conditons" : "Agree with Term & Conditions ",isOn: $read)
                        .foregroundStyle(read ? Color .green : Color .gray)
                        .bold()
                }
                .padding()
                .background(Color .secondary.opacity(0.1))
                //            .border(Color .gray, width: 3)
                .cornerRadius(15)
                
                Label(!read ? "Agreed to the term & Conditons for SignIn" : "", systemImage: !read ? "exclamationmark.triangle.fill" : "")
                    .bold()
                    .foregroundStyle(Color .red)
                
                //apple button
                
                SignInWithAppleButton(
                    .signIn,
                    onRequest: { request in
                        
                        request.requestedScopes = [.fullName, .email]
                        
                    },
                    onCompletion: { result in
                        
                        switch result {
                            
                        case .success(let authResults):
                            
                            if let appleIDCredential =
                                authResults.credential as? ASAuthorizationAppleIDCredential {

                                let userID = appleIDCredential.user

                                print("User ID:", userID)

                                // First login (Apple sends email & name)
                                if let email = appleIDCredential.email {

                                    let currentName =
                                    "\(appleIDCredential.fullName?.givenName ?? "") \(appleIDCredential.fullName?.familyName ?? "")"
                                        .trimmingCharacters(in: .whitespaces)

                                    saveAppleUser(
                                        userID: userID,
                                        name: currentName,
                                        email: email
                                    )

                                    name = currentName
                                    userEmail = email
                                }
                                else {

                                    // Future login (Apple sends nil)
                                    let users = loadAppleUsers()

                                    if let savedUser = users[userID] {
                                        name = savedUser.name
                                        userEmail = savedUser.email

                                        print("Loaded saved user:")
                                        print(savedUser.name)
                                        print(savedUser.email)
                                    }
                                }
                                
                                NotificationManager.shared.reqpermission()
                                isLoggedIn = true
                                dismiss()
                            }
                        case .failure(let error):
                            
                            print(error.localizedDescription)
                        }
                    }
                )
                .disabled(!read)
                .signInWithAppleButtonStyle(.black)
                //            .background(.gray)
                .frame(height: 50)
                .cornerRadius(12)
                .padding(.horizontal)
                
//                Spacer()
                //Google login button
                
                //end google button
                GoogleButton {
                    signInWithGoogle()
                }
                .disabled(!read)
                .padding(.horizontal)
//                Button("Sign with Google"){
//                    signInWithGoogle()
//                }
//                .disabled(!read)
                
                Button("Continue as Guest") {
                    guest = true
                    name = "Guest Mode"
                    userEmail = "guestmode@sukhnamdeveloper.org"
                    isLoggedIn = false
                }
            }
            .padding()
//            .navigationDestination(isPresented: $gotohome){
//                FormView()
//            }
        }
        
    }

    //function for google
    
    func signInWithGoogle() {
        
        guard let clientID = FirebaseApp.app()?.options.clientID else {
            return
        }

        let config = GIDConfiguration(clientID: clientID)

        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = windowScene.windows.first?.rootViewController else {
            return
        }

        GIDSignIn.sharedInstance.configuration = config

        GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { result, error in

            guard error == nil,
                  let user = result?.user,
                  let idToken = user.idToken?.tokenString
            
            else {
                return
            }

            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: user.accessToken.tokenString
            )

            Auth.auth().signIn(with: credential) { authResult, error in

                if let error = error {
                    print(error.localizedDescription)
                    return
                }
                isLoggedIn = true
                
                NotificationManager.shared.reqpermission()
                print("User Logged In")
                userEmail = authResult?.user.email ?? ""
                name = authResult?.user.displayName ?? "No name"
                print(authResult?.user.email ?? "not find email")
                dismiss()
            }
        }
    }
    //function added from chat gpt
    struct AppleUser: Codable {
        let name: String
        let email: String
    }

    func loadAppleUsers() -> [String: AppleUser] {
        guard !appleUsersData.isEmpty else {
            return [:]
        }

        return (try? JSONDecoder().decode(
            [String: AppleUser].self,
            from: appleUsersData
        )) ?? [:]
    }

    func saveAppleUser(
        userID: String,
        name: String,
        email: String
    ) {
        var users = loadAppleUsers()

        users[userID] = AppleUser(
            name: name,
            email: email
        )

        if let data = try? JSONEncoder().encode(users) {
            appleUsersData = data
        }
        
    }

}


#Preview {
    LoginView()
}
