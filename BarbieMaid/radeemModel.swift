//
//  radeemModel.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//
import SwiftUI
import Foundation
import CloudKit
struct radeemModel:Identifiable{
    let id :CKRecord.ID
    let offer : String
    let status : Bool
    let offerCode:String
}
