//
//  ofrmodel.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//
import SwiftUI
struct Offer : Identifiable{
    let id :UUID = UUID()
    let email:String
    let title:String
    let image:UIImage
    let description:String
    let coupanCode:String
    let offerCode:String
    let expiry:Date
}
