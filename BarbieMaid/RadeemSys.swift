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
    let database = CKContainer.default().publicCloudDatabase
    @Published var radeemList:[radeemModel] = []
    var recordId:CKRecord?
    func saveRadeem(offername:String,status:Bool){
        
        let record = CKRecord(recordType: "Radeem")
        record["offer"] = offername as CKRecordValue
        record["status"] = status as CKRecordValue
        
        database.save(record) { record, _ in
            if let data = record{
                self.recordId = data
                print("saved data")
                
                }
            
            }
        }
    func checkStatus(){
        let query = CKQuery(recordType: "Radeem", predicate: NSPredicate(value: true))
        guard let record = recordId else{return}
        database.fetch(withRecordID: record.recordID) { data, error in
            if let data = data{
                let offer = data["offer"] as? String ?? ""
                let status = data["status"] as? Bool ?? false
                
                DispatchQueue.main.async {
                    self.radeemList.append(radeemModel(offer: offer, status: status))
                }
                
                
            }
            else{
                print("Data not Founf")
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

