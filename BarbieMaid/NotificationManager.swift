//
//  NotificationManager.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//


//
//  NotificationManager.swift
//  AdminAppBarbie
//
//  Created by Sukhnam on 2026-05-18.
//

import UserNotifications
import CloudKit
internal import UIKit
class NotificationManager {

    let database = CKContainer(identifier: "iCloud.sukhnam.BarbieMaid").publicCloudDatabase

    func createSubscription() {

        let subscriptionID = "new-order-subscription3"

        let predicate = NSPredicate(value: true)

        let subscription = CKQuerySubscription(
            recordType: "Offer",
            predicate: predicate,
            subscriptionID: subscriptionID,
            options: [.firesOnRecordCreation]
        )

        let notificationInfo = CKSubscription.NotificationInfo()

        // Silent notification
//        notificationInfo.shouldSendContentAvailable = true

        // Visible notification
        notificationInfo.title = "New Offer"
        notificationInfo.alertBody = "New offer by Barbee maids"
        notificationInfo.soundName = "sound.caf"

        subscription.notificationInfo = notificationInfo

        database.save(subscription) { returnedSubscription, error in

            if let error = error {
                print("Subscription Error: \(error)")
            } else {
                print("Subscription Created Successfully ")
            }
        }
    }
    static let shared  = NotificationManager()
    func reqpermission(){
        
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert,.sound,.badge]) { granted, error in
            if granted{
                DispatchQueue.main.async {
                    UIApplication.shared.registerForRemoteNotifications()
                }
            }
        }
    }
}
