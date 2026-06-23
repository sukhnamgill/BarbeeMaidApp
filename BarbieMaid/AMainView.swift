//
//  AMainView.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-04-11.
//

import SwiftUI

struct AMainView:View{
    @State var selectedtab = 0
    var body: some View{
                        TabView(selection:$selectedtab){
                    MainView()
                        .tabItem{
                            Label("Home",systemImage: "house.fill")
                        }
                        .tag(0)
                    HistoryView()
                        .tabItem{
                            Label("History",systemImage: "book.fill")
                        }
                        .tag(1)
                            
                    Offerview()
                        .tabItem{
                            Label("Offer",systemImage: "flame.fill")
                                }
                                
                        .tag(3)
                        .badge(5)

                    ProfileView()
                        .tabItem{
                            Label("Profile",systemImage: "person.fill")
                        }
                        .tag(2)
                }
                                    }
        
}
#Preview {
    AMainView()
}
