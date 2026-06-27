//
//  Offer.swift
//  BarbieMaid
//
//  Created by Sukhnam Gill on 23/06/26.
//
import Combine
import CloudKit
internal import UIKit
class OfferModel:ObservableObject{
    @Published var offerList:[Offer] = []


let database = CKContainer.default().publicCloudDatabase

    func fetchOffers() {
//        print("fetch offers functio called")
        self.offerList.removeAll()
        let query = CKQuery(recordType: "Offer", predicate: NSPredicate(value: true))
        
        database.fetch(withQuery: query) { result in
            switch result {
            case .success(let success):
                
                for (_, recordResult) in success.matchResults {
                    switch recordResult {
                    case .success(let record):
                        
                        let title = record["title"] as? String ?? ""
                        let description = record["description"] as? String ?? ""
                        let email = record["email"] as? String ?? ""
                        let coupanCode = record["coupanCode"] as? String ?? ""
                        let offerCode = record["offerCode"] as? String ?? ""
                        let expiry = record["expiry"] as? Date ?? Date()
//                        let imageData = record["image"] as? Data
                        if let asset = record["image"] as? CKAsset,
                           let fileurl = asset.fileURL,
                           let data = try? Data(NSData(contentsOf: fileurl)),
                           let image = UIImage(data:data){
                            
                            DispatchQueue.main.async{
                                
                                self.offerList.append(Offer(email: email, title: title, image: image, description: description,coupanCode: coupanCode,offerCode: offerCode,expiry: expiry))
                            }
                        }
//                        print(title)
//                            DispatchQueue.main.async {
//                                self.offerList.append(Offer(email: email, title: title, image: imagex, description: description))
//
//                                // Use image here
////                                self.offerList.removeAll()
//                                print("array started")
//                                                                
//                            }
                        
                        
                    case .failure(let error):
                        print(error)
                    }
                }
                
            case .failure(let error):
                print(error)
            }
        }
    }
}
