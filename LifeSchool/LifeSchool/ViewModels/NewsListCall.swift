//
//  NewsListCall.swift
//  LifeSchool
//
//

import Foundation
import Alamofire

class NewsListCall: ObservableObject {
    @Published var newsModel: [NewsModel] = []
    
    var url = Apis().newsList
    
    func getNewsList() {
        
    }
    
}



