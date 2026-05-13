//
//  MapVC+Firebase.swift
//  ADD Alarm
//
//  Created by Mostafizur Rahman on 13/6/20.
//  Copyright © 2020 Rashedul Hoque. All rights reserved.
//

import UIKit
import SwiftyJSON
import FirebaseFirestore

extension MapViewController{
    
      func deleteUserFromFirebase(){
                   let defaultAppDatabase = Firestore.firestore()
                   defaultAppDatabase.settings = self.getFireStoreSettings()
    
        defaultAppDatabase.collection("users").document(Helper.getDeviceID()).delete(){ err in
                       if let err = err {
                           print("Error writing document 1 rashed: \(err)")
                       } else {
                           print("Status updated successfully! 2 rashed")
                       }
                   }
               }
    
    func deleteMarkedPlaceFromFirebase(_ place: MarkedPlace){
                 let defaultAppDatabase = Firestore.firestore()
                 defaultAppDatabase.settings = self.getFireStoreSettings()
  
        defaultAppDatabase.collection("marked_places").document(place.id ?? "").delete(){ err in
                     if let err = err {
                         print("Error writing document: 3 rashed \(err)")
                     } else {
                         print("Status updated successfully! 4 rashed")
                     }
                 }
             }
    
    func deleteMarkedPlaceAndUpdateStatusFromFirebase(_ place: MarkedPlace){
              let defaultAppDatabase = Firestore.firestore()
              defaultAppDatabase.settings = self.getFireStoreSettings()
            var dic = place.statuses!
            dic.removeValue(forKey:Helper.getDeviceID())
              defaultAppDatabase.collection("marked_places").document(place.id ?? "").updateData([
                "statuses": dic,
                "mark_state" : place.mark_state!
              ]){ err in
                  if let err = err {
                      print("Error writing document: 5 rashed \(err)")
                  } else {
                      print("Status updated successfully! 6 rashed")
                  }
              }
          }
    
    
    
    
    func updateMarkedPlaceBaseOnTimerToFirebase(_ place: MarkedPlace){
              let defaultAppDatabase = Firestore.firestore()
              defaultAppDatabase.settings = self.getFireStoreSettings()
              defaultAppDatabase.collection("marked_places").document(place.id ?? "").updateData([
                  "mark_state": place.mark_state!,
                  "yellow_hit": place.yellow_hit!,
                  "update_time": Date().millisecondsSince1970,
                  "statuses": place.statuses!
              ]){ err in
                  if let err = err {
                      print("Error writing document: 7 rashed \(err)")
                  } else {
                      print("Status updated successfully   8 rashed")
                  }
              }
          }
    
    func updateRedMarkedPlaceToFirebase(_ place: MarkedPlace, isDanger: Bool, yellowHit:Int){
               let defaultAppDatabase = Firestore.firestore()
               defaultAppDatabase.settings = self.getFireStoreSettings()
               
               var dic = place.statuses!
               dic.updateValue(isDanger, forKey: Helper.getDeviceID())
               defaultAppDatabase.collection("marked_places").document(place.id ?? "").updateData([
                   "mark_state": place.mark_state!,
                   "yellow_hit": yellowHit,
                   //"update_time": Date().millisecondsSince1970,
                   "statuses": dic
               ]){ err in
                   if let err = err {
                       print("Error writing document: 9 rashed \(err)")
                   } else {
                       print("Status updated successfully   10 rashed")
                   }
               }
           }
    
    func updateMarkedPlaceToFirebase(_ place: MarkedPlace, isDanger: Bool , yellowHit : Int){
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            var dic = place.statuses!
            dic.updateValue(isDanger, forKey: Helper.getDeviceID())
            defaultAppDatabase.collection("marked_places").document(place.id ?? "").updateData([
                "mark_state": place.mark_state!,
                 "yellow_hit": yellowHit,
               // "update_time": Date().millisecondsSince1970,
                "statuses": dic
            ]){ err in
                if let err = err {
                    print("Error writing document: 11 rashed \(err)")
                } else {
                    print("Status updated successfully   12 rashed")
                }
            }
        }
        
    
   
    func addMarkedPlaceToFirebase(_ place: GooglePlace?, isDanger: Bool , markState : String){
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("marked_places").addDocument(data:[
                "name": place?.name ?? "",
                "address": place?.address ?? "",
                "lat": place?.coordinate.latitude ?? "",
                "lng": place?.coordinate.longitude ?? "",
                "mark_state": markState,
                "yellow_hit": 1,
                "update_time": Date().millisecondsSince1970,
                "statuses": [Helper.getDeviceID() : isDanger]
            ]){ err in
                if let err = err {
                    print("Error writing document: 13 rashed \(err)")
                } else {
                    print("Status added  successfully! 14 rashed")
                    
                }
            }
        }
        
        func getMarkedPlacesFromFirebase() {
            
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("marked_places").addSnapshotListener { querySnapshot, error in
                guard let snapshot = querySnapshot else {
                    print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                    return
                }
                
                    snapshot.documentChanges.forEach { change in
                    print("Current data: \(change.document.data())")
                    
                    let json = JSON(change.document.data())
                    let place = MarkedPlace(json: json)
                    place.id = change.document.documentID
                    
                    if let oldPlaceIndex = self.markedPlaces.firstIndex(where: { ($0.name == place.name && $0.address == place.address) }){
                        self.markedPlaces[oldPlaceIndex] = place
                    }else{
                        self.markedPlaces.append(place)
                    }
                }
                
                self.refreshMarkers()
                self.updateSelectedLocaitonButtons()
            }
        }
        

        func getMylastTime() {
            
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("users").document(Helper.getDeviceID()).addSnapshotListener { querySnapshot, error in
                guard let snapshot = querySnapshot else {
                    print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                    return
                }
                
                if let time = snapshot.data()?["last_time"] as? Timestamp {
                    self.lastUpdatedDate = time.dateValue()
                }
                
            }
        }
        
        func updatetMylastTimeAsOldDate() {
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            let date = Date().dateAddingNumberOfDays(days: -15)
            defaultAppDatabase.collection("users").document(Helper.getDeviceID()).setData([
                "last_time": date
            ]){ err in
                if let err = err {
                    print("Error writing document: 15 rashed \(err)")
                } else {
                    print("Status updated successfully! 16  rashed")
                    
                    self.lastUpdatedDate  = date
                }
            }
        }
        
    
    func updatetMylastTime(mark_State : String) {
           let defaultAppDatabase = Firestore.firestore()
           defaultAppDatabase.settings = self.getFireStoreSettings()
           
           let date = Date()
           defaultAppDatabase.collection("users").document(Helper.getDeviceID()).setData([
               "last_time": date,
               "last_mark_State": mark_State
           ]){ err in
               if let err = err {
                   print("Error writing document: 17 rashed\(err)")
               } else {
                   print("Status updated successfully! 18  rashed")
                   self.lastUpdatedDate  = date
                   
                
               }
           }
       }
        
        func getFireStoreSettings() -> FirestoreSettings {
            let settings = FirestoreSettings()
            settings.isPersistenceEnabled = false
            return settings
        }
    
}
