//
//  DataModel.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-04-02.
//
import Foundation
struct DataModel: Identifiable {
    var id: UUID = UUID()
    var name: String
    var address:String
//    var services:Set<String>
    var phone_num:String
    var email:String
    var date:Date
    var isCompleted:Bool
    var amount:Double
    var notes:String
    var appointmentdate:Date
    //hours
    var title:String
    var hours:Int
    var homeaddress:String
    var pricePH:Double
    
    //baby sitter services
    var numChild:Int?
    var ageChild:Int?
    var servicetype:String?
    var phone_babysitter:[String]?
    
    //data model for the laundry and moving
    var loads:Int?
    var pickup:String?
    var dropoff:String?
    
    
    
}
