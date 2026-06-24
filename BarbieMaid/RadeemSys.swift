//
//  RadeemSys.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//
import CloudKit
import Combine
import Foundation
import SwiftUI
class RadeemSys:ObservableObject{
    let database = CKContainer.default().privateCloudDatabase
    @Published var radeemList:[radeemModel] = []
    
    var recordId:CKRecord?
    func saveRadeem(offername:String,status:Bool,offerCode:String){
        
        let record = CKRecord(recordType: "Radeem")
        record["offer"] = offername as CKRecordValue
        record["status"] = status as CKRecordValue
        record["offerCode"] = offerCode as CKRecordValue
        
        database.save(record) { record, _ in
            if let data = record{
                self.recordId = data
                print("saved data")
                
            }
            
        }
    }
    func fetchRadeem() {
        
        let query = CKQuery(
            recordType: "Radeem",
            predicate: NSPredicate(value: true)
        )
        
        database.fetch(withQuery: query) { result in
            switch result {
                
            case .success(let success):
                print("sucessly fetched")
                
                let records = success.matchResults.compactMap { _, recordResult -> radeemModel? in
                    
                    guard let record = try? recordResult.get(),
                          let offer = record["offer"] as? String,
                          let status = record["status"] as? Bool,
                          let offerCode = record["offerCode"] as? String
                    else {
                        return nil
                    }
                     print("Data is stored")
                    return radeemModel(
                        id: record.recordID,
                        offer: offer,
                        status: status,
                        offerCode: offerCode
                    )
                }
                
                DispatchQueue.main.async {
                    self.radeemList = records
                    print(self.radeemList)
                }
                
            case .failure(let error):
                print("Fetch Error: \(error.localizedDescription)")
            }
        }
    }
    
    
    // function for the updatinf the status of the radeemation
    func updateStatus(){
        let query = CKQuery(recordType: "Radeem", predicate: NSPredicate(value: true))
        guard let record = recordId else{return}
        
        database.fetch(withRecordID: record.recordID) { data, error in
            if let data = data{
                
                data["status"] = false as CKRecordValue
                //                print("Data is updated sucesssfully")
                
                self.database.save(data) { data, error in
                    if let data = data{
                        print("updated")
                    }
                    else{
                        print("Failed to update")
                    }
                }
                
                
            }
            
        }
        
    }
}

