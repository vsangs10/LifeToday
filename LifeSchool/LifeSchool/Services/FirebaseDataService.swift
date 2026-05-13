//
//  FirebaseDataService.swift
//  LifeSchool
//
//

import Foundation
import UIKit
import SwiftyJSON
import FirebaseFirestore


let appDelegate = UIApplication.shared.delegate as! AppDelegate


class FirebaseDataService {
    
    /*
    ================================================
    =========== Fetch data from Server =============
    ================================================
    */
    
    func fetchLatestNewsFromServer() {
        
        let defaultAppDatabase = Firestore.firestore()
        defaultAppDatabase.settings = self.getFireStoreSettings()
        
        defaultAppDatabase.collection("news").addSnapshotListener { querySnapshot, error in
            guard let snapshot = querySnapshot else {
                print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                return
            }
            
            snapshot.documentChanges.forEach { change in
                print("Current data: \(change.document.data())")
                
                let json = JSON(change.document.data())
                let anews = NewsModel(json: json)
                print("place : \(String(describing: anews.newsTitle))")
                appDelegate.newsList.append(anews)
                
            }
                       
        }
    }
    
    func fetchLatestAnnouncementFromServer() {
        
        let defaultAppDatabase = Firestore.firestore()
        defaultAppDatabase.settings = self.getFireStoreSettings()
        
        defaultAppDatabase.collection("announcement").addSnapshotListener { querySnapshot, error in
            guard let snapshot = querySnapshot else {
                print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                return
            }
            
            snapshot.documentChanges.forEach { change in
                print("Current data: \(change.document.data())")
                
                let json = JSON(change.document.data())
                let anAnnounce = NewsModel(json: json)
                print("aanouncement : \(String(describing: anAnnounce.newsTitle))")
                appDelegate.announcementList.append(anAnnounce)
                
            }
                       
        }
    }
    
    func fetchLatestCalenderEventFromServer() {
        
        let defaultAppDatabase = Firestore.firestore()
        defaultAppDatabase.settings = self.getFireStoreSettings()
        
        defaultAppDatabase.collection("calendar_event").addSnapshotListener { querySnapshot, error in
            guard let snapshot = querySnapshot else {
                print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                return
            }
            
            snapshot.documentChanges.forEach { change in
               // print("Current data: \(change.document.data())")
                
                let json = JSON(change.document.data())
                let calender = CalendarModel(json: json)
               // print("event : \(String(describing: calender.eventTitle))")
                calender.eventDate = HelperClas.getTimeStampValueToReadableDateString(timeStamp: calender.timeStampDate)
                appDelegate.calendarEventList.append(calender)
                
                
            }
                       
        }
    }
    
    
    func fetchLatestGalleryPhotosFromServer() {
        
        let defaultAppDatabase = Firestore.firestore()
        defaultAppDatabase.settings = self.getFireStoreSettings()
        
        defaultAppDatabase.collection("images").addSnapshotListener { querySnapshot, error in
            guard let snapshot = querySnapshot else {
                print("Erreur listening for Reservation updates: \(error?.localizedDescription ?? "No error")")
                return
            }
            
            snapshot.documentChanges.forEach { change in
                print("Current data: \(change.document.data())")
                
                let json = JSON(change.document.data())
                let calendar = CalendarModel(json: json)
                print("place : \(String(describing: calendar.eventTitle))")
                appDelegate.calendarEventList.append(calendar)
                
            }
                       
        }
    }
    
    
    /*
    ================================================
    =========== Upload Data to Server ==============
    ================================================
    */
    
    func addNewNewsToServer(_ newsModel: NewsModel){
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("news").addDocument(data:[
                "id": newsModel.id! as String,
                "newsTitle":newsModel.newsTitle! as String,
                "newsDescription":(newsModel.newsDescription ?? "") as String,
                "startDate": String(newsModel.startDate),
            "endDate": String(newsModel.endDate)
            ]){ err in
                if let err = err {
                    print("Error writing document: \(err)")
                } else {
                    print("new news added  successfully")
                    
                }
            }
        }
    
    func addNewAnnouncementToServer(_ newsModel: NewsModel){
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("announcement").addDocument(data:[
                "id": newsModel.id! as String,
                "newsTitle":newsModel.newsTitle! as String,
                "newsDescription":(newsModel.newsDescription ?? "") as String,
                "startDate": String(newsModel.startDate),
            "endDate": String(newsModel.endDate)
            ]){ err in
                if let err = err {
                    print("Error writing document: \(err)")
                } else {
                    print("new news added  successfully")
                    
                }
            }
        }
    
    func addNewEventToServer(_ aEvent: CalendarModel){
            let defaultAppDatabase = Firestore.firestore()
            defaultAppDatabase.settings = self.getFireStoreSettings()
            
            defaultAppDatabase.collection("calendar_event").addDocument(data:[
                "id": aEvent.id! as String,
                "eventTitle":aEvent.eventTitle! as String,
                "startTime":(aEvent.startTime ?? "") as String,
                "endTime":(aEvent.endTime ?? "") as String,
                "date": String(aEvent.timeStampDate)
            ]){ err in
                if let err = err {
                    print("Error writing document: \(err)")
                } else {
                    print("new event added  successfully!")
                    
                }
            }
        }
    
    
    func getFireStoreSettings() -> FirestoreSettings {
        let settings = FirestoreSettings()
        settings.isPersistenceEnabled = false
        return settings
    }
}
