//
//  Database connection.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-04-02.
//
import Foundation
import Combine
import CloudKit
import SwiftUI
class DatabaseConnection:ObservableObject{

    var db = CKContainer.default().publicCloudDatabase
    @AppStorage("userEmail") var UserEmail:String  = ""
    func savedata(data:DataModel){
        let record = CKRecord(recordType:"AppBarbie")
        
        record["name"] = data.name as CKRecordValue
        record["address"] = data.address as CKRecordValue
        record["email"] = data.email as CKRecordValue
        record["phone"] = data.phone_num as CKRecordValue
        record["date"] = data.date as CKRecordValue
        record["amount"] = data.amount as CKRecordValue
        record["serviceComplete"] = data.isCompleted as CKRecordValue
        record["notes"] = data.notes as CKRecordValue
        record["appointmentdate"] = data.appointmentdate as CKRecordValue
        // new added (30-may-2026)
        record["title"] = data.title as CKRecordValue
        record["hours"] = data.hours as CKRecordValue
        record["homeaddress"] = data.homeaddress as CKRecordValue
        record["hourPH"] = data.pricePH as CKRecordValue
        // baby sitting app data
        record["numberChild"] = (data.numChild ?? 0) as CKRecordValue
        record["ageChild"] =  (data.ageChild ?? 0 )as CKRecordValue
        record["serviceType"] = (data.servicetype ?? "") as CKRecordValue
        record["phoneParent"] = (data.phone_babysitter ?? []) as CKRecordValue
        //laundry
        record["pickup"] = (data.pickup ?? "") as CKRecordValue
        record["drop"] = (data.dropoff ?? "") as CKRecordValue
        record["loads"] = (data.loads ?? 0) as CKRecordValue
        
        
        db.save(record){record , fail in
            if let record = record{
                print("record is saved the sucessfully\(record)")
            }
            else{
                print("data does not save")
            }
            
        }
        
    }
    //data fetching function
    @Published var History: [DataModel] = []

//    var database = CKContainer.default().publicCloudDatabase

         func fetchPersons() {
            
            let query = CKQuery(
                recordType: "AppBarbie",
                predicate: NSPredicate(format: "email == %@",UserEmail )
            )

            db.fetch(withQuery: query) { result in

                DispatchQueue.main.async {

                    switch result {

                    case .success(let success):

                        let records = success.matchResults
                        self.History.removeAll()
                        self.History = records.compactMap { _, result in

                            switch result {

                            case .success(let record):

                                let name = record["name"] as? String ?? ""
                                let email = record["email"] as? String ?? ""
                                let address = record["address"] as? String ?? ""
                                
                                let phone = record["phone"] as? String ?? ""
                                let date = record["date"] as? Date ?? Date()
                                let amt = record["amount"] as? Double ?? 0.0
                                
                                let serviceComplete = record["serviceComplete"] as? Bool ?? false
                                let notes = record["notes"] as? String ?? ""
                                let aptmnt = record["appointmentdate"] as? Date ?? Date()
                                
                                //newly added today
                                let title = record["title"] as? String ?? ""
                                let hours = record["hours"] as? Int ?? 0
                                let homeaddress = record["homeaddress"] as? String ?? ""
                                let hourPH = record["hourPH"] as? Double ?? 0.0
                                // baby sitter
                                let serviceType = record["serviceType"] as? String ?? ""
                                let numberChild = record["numberChild"] as? Int ?? 0
                                let ageChild = record["ageChild"] as? Int ?? 0
                                let phoneparent = record["phoneParent"] as? [String] ?? []
                                //laundry  data model
                                let pickup = record["pickup"] as? String ?? ""
                                let dropoff = record["drop"] as? String ?? ""
                                let loads = record["loads"] as? Int ?? 0
                                

                                
                                return DataModel(
                                    id: UUID(),
                                    name: name,
                                    address: address,
                                    phone_num: phone,
                                    email:email,
                                    date: date,
                                    isCompleted: serviceComplete,
                                    amount:amt,
                                    notes:notes,
                                    appointmentdate:aptmnt,
                                    title:title,
                                    hours:hours,
                                    homeaddress: homeaddress,
                                    pricePH: hourPH,
                                    // babby sitter
                                    numChild: numberChild,
                                    ageChild: ageChild,
                                    servicetype: serviceType,
                                    phone_babysitter: phoneparent,
                                    loads: loads,
                                    pickup: pickup,
                                    dropoff: dropoff,
                                    
                                    
                                    

                                    
                                )

                            case .failure:
                                return nil
                            }
                        }

                    case .failure(let error):
                        print(error.localizedDescription)
                    }
                }
            }
        }
    

    func deleteAllRecords(completion: @escaping (Result<Void, Error>) -> Void) {
        
//        let database = CKContainer.default().privateCloudDatabase
        
        // Replace "Orders" with your Record Type
        let predicate = NSPredicate(format: "email == %@", UserEmail)
        let query = CKQuery(recordType: "AppBarbie", predicate: predicate)
        
        var recordsToDelete: [CKRecord.ID] = []
        
        // Fetch records
        let operation = CKQueryOperation(query: query)
        
        operation.recordMatchedBlock = { recordID, result in
            switch result {
            case .success(_):
                recordsToDelete.append(recordID)
                
            case .failure(let error):
                print("Fetch Error: \(error.localizedDescription)")
            }
        }
        
        operation.queryResultBlock = { result in
            switch result {
            case .success:
                
                // If no records found
                if recordsToDelete.isEmpty {
                    DispatchQueue.main.async {
                        completion(.success(()))
                    }
                    return
                }
                
                // Delete fetched records
                let deleteOperation = CKModifyRecordsOperation(
                    recordsToSave: nil,
                    recordIDsToDelete: recordsToDelete
                )
                
                deleteOperation.modifyRecordsResultBlock = { deleteResult in
                    DispatchQueue.main.async {
                        switch deleteResult {
                        case .success:
                            print("All records deleted successfully")
                            completion(.success(()))
                            
                        case .failure(let error):
                            print("Delete Error: \(error.localizedDescription)")
                            completion(.failure(error))
                        }
                    }
                }
                
                self.db.add(deleteOperation)
                
            case .failure(let error):
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }
        
        db.add(operation)
    }
}


