//
//  ModelMainView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-04-08.
//
import SwiftUI
import Foundation
struct ModelMainView: Identifiable{
    var id:UUID = UUID()
    var title:String
    var price:[Double]
    var services:[String]
    var color:Color
    var image:String
    
}
