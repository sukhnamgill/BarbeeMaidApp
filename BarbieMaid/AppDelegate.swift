//
//  AppDelegate.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//


//
//  AppDelegate.swift
//  AdminAppBarbie
//
//  Created by Sukhnam on 2026-05-18.
//
internal import UIKit
import UserNotifications

class AppDelegate: NSObject,
                   UIApplicationDelegate,
                   UNUserNotificationCenterDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions:
        [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {

        let center = UNUserNotificationCenter.current()

        center.delegate = self

//        center.requestAuthorization(
//            options: [.alert, .sound, .badge]
//        ) { granted, error in
//
//            print("Permission Granted: \(granted)")
//
//            if let error = error {
//                print(error.localizedDescription)
//            }
//
//            DispatchQueue.main.async {
//
//                UIApplication.shared.registerForRemoteNotifications()
//            }
//        }

        return true
    }
}
