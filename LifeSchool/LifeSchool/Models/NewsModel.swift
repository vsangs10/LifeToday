//
//  NewsModel.swift
//  LifeSchool
//
//

import Foundation
import SwiftyJSON
import Firebase


class NewsModel {
    
    var id: String? = nil
    var newsTitle: String? = nil
    var newsDescription: String? = nil
    var startDate: TimeInterval = 0
    var endDate: TimeInterval = 0
    
    
    init() {
        self
    }
    
    
    required init(json: JSON) {

        id = json["id"].stringValue
        newsTitle = json["newsTitle"].stringValue
        newsDescription = json["newsDescription"].stringValue
        startDate = json["startDate"].doubleValue
        endDate = json["endDate"].doubleValue

    }
}
