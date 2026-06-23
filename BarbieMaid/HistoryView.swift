//
//  HistoryView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-04-12.
//
import SwiftUI
import Foundation
struct HistoryView :View{
    @EnvironmentObject var db2 :DatabaseConnection
    @State var selectscreen = 0
    var body: some View{
        VStack{
            Text("HISTORY")
                .foregroundStyle(Color .gray)
                .font(Font.largeTitle.bold())
            Text("Swipe-down to Refresh")
                .foregroundStyle(Color .gray)

                .font(Font.caption.italic())
            Picker("select",selection: $selectscreen){
                Text("Completed").tag(0)
                Text("Pending").tag(1)
            }
            .pickerStyle(.segmented)
            .padding()
            
            
            if selectscreen == 0{
                Completed()
                
            }
            else{
                Pending()
            }
            
        }
        
        
//            print("work on appaer")
//             data = db2.fetchData()
        
    }
}

//view model for complted payment
struct Completed:View{
    @EnvironmentObject var db2 : DatabaseConnection
    
    
    //    @ObservedObject var db2 : DatabaseConnection
    var body :some View{
        NavigationStack{
            VStack{
                
                
                List{
                    ForEach(db2.History){item in
                        if item.isCompleted == true{
                            
                            NavigationLink(destination: {
                                OpenView(details: DataModel(name: item.name, address: "", phone_num: item.phone_num, email: item.email, date: item.date, isCompleted: item.isCompleted, amount: item.amount, notes: item.notes, appointmentdate:item.appointmentdate, title: item.title, hours: item.hours, homeaddress: item.homeaddress, pricePH: item.pricePH, numChild: item.numChild, ageChild: item.ageChild, servicetype: item.servicetype, phone_babysitter:item.phone_babysitter, loads: item.loads, pickup: item.pickup, dropoff:item.dropoff))
                            }, label: {
                                VStack{
                                    Text(item.title)
                                    Text(item.date.formatted(
                                        date: .abbreviated,
                                        time: .shortened
                                    ))
                                    .font(.caption)
                                }
                            })
                        }
                    }
                    //foreach for the getting the data
                }
                .refreshable {
                    db2.fetchPersons()
                }
                .onAppear{
                    db2.fetchPersons()
                }
            }
                        
        }
        
    }
    }

//pending view
struct Pending:View{
    @EnvironmentObject var db2 : DatabaseConnection
    var body :some View{
        
        NavigationStack{
            VStack{
                
                
                List{
                    ForEach(db2.History){item in
                        
                        if item.isCompleted == false{
                            NavigationLink(destination: {
                                OpenView(details: DataModel(name: item.name, address: "", phone_num: item.phone_num, email: item.email, date: item.date, isCompleted: item.isCompleted, amount: item.amount, notes: item.notes, appointmentdate:item.appointmentdate, title: item.title, hours: item.hours, homeaddress: item.homeaddress, pricePH: item.pricePH, numChild: item.numChild, ageChild: item.ageChild, servicetype: item.servicetype, phone_babysitter:item.phone_babysitter, loads: item.loads, pickup: item.pickup, dropoff:item.dropoff))                        }, label: {
                                    VStack{
                                        Text(item.title)
                                        Text(item.date.formatted(
                                            date: .abbreviated,
                                            time: .shortened
                                        ))
                                        .font(.caption)
                                    }
                                })
                            //                        Text(item.email)
                        }
                    }
                    //foreach for the getting the data
                }
                .refreshable {
                    db2.fetchPersons()
                }
                .onAppear{
                    db2.fetchPersons()
                }
            }
                    }
    }}

//preview for History view
#Preview {
    HistoryView()
}
