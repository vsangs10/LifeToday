//
//  CalendarModel.swift
//  LifeSchool
//
//

import Foundation
import SwiftyJSON
import Firebase


class CalendarModel {
    
    var id: String? = nil
    var startTime: String? = nil
    var endTime: String? = nil
    var eventTitle: String? = nil
    var timeStampDate: TimeInterval = 0
    var eventDate  = ""
    
    init() {
        self
    }
    
    required init(json: JSON) {

        id = json["id"].stringValue
        startTime = json["startTime"].stringValue
        endTime = json["endTime"].stringValue
        eventTitle = json["eventTitle"].stringValue
        timeStampDate = json["date"].doubleValue

    }
}

