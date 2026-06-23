//
//  BarbieMaidApp.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-03-13.
//

import SwiftUI
import FirebaseCore
@main
struct BarbieMaidApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate

    @StateObject var db = DatabaseConnection()
        
    init() {
        NotificationManager().createSubscription()

            FirebaseApp.configure()
        }
        
    var body: some Scene {
        WindowGroup {
            //            TaxiView()
            
            ContentViews()
                .environmentObject(db)
            
        }
    }
}


