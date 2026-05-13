//
//  HelperClass.swift
//  DrawerMenu
//
//

import Foundation
import UIKit


class HelperClas: NSObject {
//   static let hexaCodeToUIColor = {
//        (hexaCode:String)->UIColor in
//       let color2 = UIColor(white: 0xaaa , alpha:1)
//        //9E1C40
//       return color2
//    }
    
    
    static func stringDateToTimeStampValue(stringDate: String) ->TimeInterval{
        
        let dfmatter = DateFormatter()
        dfmatter.dateFormat = "MM/dd/yyyy" // "yyyy-MM-dd"
        let date = dfmatter.date(from: stringDate)
        let dateStamp:TimeInterval = date!.timeIntervalSince1970
        let dateSt:TimeInterval = TimeInterval(dateStamp)
        return dateSt
    }
    
    
    
    static func stringYYMMDDDateToTimeStampValue(stringDate: String) ->TimeInterval{
        
        let dfmatter = DateFormatter()
        dfmatter.dateFormat = "yyyy-MM-dd" // "yyyy-MM-dd"
        let date = dfmatter.date(from: stringDate)
        let dateStamp:TimeInterval = date!.timeIntervalSince1970
        let dateSt:TimeInterval = TimeInterval(dateStamp)
        return dateSt
    }

    
   static func getReadableDate(timeStamp: TimeInterval) -> String? {
        let date = Date(timeIntervalSince1970: timeStamp)
        let dateFormatter = DateFormatter()
        
        if Calendar.current.isDateInTomorrow(date) {
            return "Tomorrow"
        } else if Calendar.current.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            dateFormatter.dateFormat = "MMM d, yyyy"
            return dateFormatter.string(from: date)
        }
    }
    
    
    static func getTimeStampValueToReadableDate(timeStamp: TimeInterval) -> Date {
         return Date(timeIntervalSince1970: timeStamp)
 
     }
    
    static func getTimeStampValueToReadableDateString(timeStamp: TimeInterval) -> String {
          let date = Date(timeIntervalSince1970: timeStamp)
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        return  dateFormatter.string(from: date)
 
     }
    
    
    static func getAppColor()->UIColor{
        return hexStringToUIColor(hex: "90E0EF")
    }
    
    static func getAppNavColor()->UIColor{
        return hexStringToUIColor(hex: "0DAA40")
    }
    
    static func getAppNavTextColor()->UIColor{
        return hexStringToUIColor(hex: "000")
    }
    
    static func getLeftMenuBackgroundColor()->UIColor{
        return hexStringToUIColor(hex: "0D2240")
    }
    
    static func getLeftMenuSelectionColor()->UIColor{
        return hexStringToUIColor(hex: "0D4240")
    }
    
    static func getLeftMenuTextColor()->UIColor{
        return hexStringToUIColor(hex: "E74C3C")
    }
    
    static func getLeftMenuProfileSectionBackgroundColor()->UIColor{
        return hexStringToUIColor(hex: "#34495E")
    }
    
    static func getLeftMenuProfileUserTextColor()->UIColor{
        return hexStringToUIColor(hex: "9E1C40")
    }
    

    
    
   static private func hexStringToUIColor (hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }

        if ((cString.count) != 6) {
            return UIColor.gray
        }

        var rgbValue:UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)

        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
}
