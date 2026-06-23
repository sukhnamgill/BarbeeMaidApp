//
//  ContentView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-03-13.
//

import SwiftUI

struct ContentViews: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("gotohome") var gotohome: Bool = false
    @AppStorage("guest") var guest: Bool = false
    var body: some View {
        NavigationStack {
            if ((isLoggedIn == true )||(  guest == true))
            {
//                print("login is the true or gureets id the true")
                AMainView()

                
                
            } else {
                LoginView()
 
            }
        }
    }
}

#Preview {
    ContentViews()
}
