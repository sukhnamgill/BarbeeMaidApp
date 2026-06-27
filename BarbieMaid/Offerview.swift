import SwiftUI

struct Offerview: View {
    @AppStorage("userEmail") var userEmail: String = ""
    @StateObject private var radeemDB = RadeemSys()
    @StateObject private var db = OfferModel()
    @StateObject var radeemSys = RadeemSys()
    @State var status:Bool = false
    @State var RadeemList:[radeemModel] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    VStack(spacing: 10) {
                        Image("offerImage")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)

                        Text("Bonus & Offers")
                            .font(.largeTitle.bold())
                            .fontDesign(.rounded)

                        Text("Enjoy Trending Offers and Get Bonus")
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
//                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    LazyVStack(spacing: 20) {
                        ForEach(db.offerList.filter {
                            $0.email == userEmail || $0.email == "All"
                        }) { item in
                            

                            NavigationLink {
                                offerDetailView(
                                    listradeem: RadeemList,
                                    data: Offer(
                                        email: item.email,
                                        title: item.title,
                                        image: item.image,
                                        description: item.description,
                                        coupanCode: item.coupanCode,
                                        offerCode: item.offerCode,
                                        expiry: item.expiry
                                    ))
                            } label: {
                                Image(uiImage: item.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: .infinity)
                                    .cornerRadius(10)

                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
                .onAppear{
                    //fetching the radeem status
                    
                        radeemDB.fetchRadeem{item in
                            RadeemList = item
//                            print(item)
                        }
                    DispatchQueue.main.asyncAfter(deadline: .now()+5, execute: {
                        print("data on appear")
                            for i in RadeemList{
                                print("Offers ---",i.offerCode)
                            }

                    })
                                        
                    
                }
            }
//            .navigationTitle("Offers")
            .refreshable {
                db.fetchOffers()
                
            }
            .task {
                db.fetchOffers()
            }
        }
    }
}

#Preview {
    Offerview()
}
