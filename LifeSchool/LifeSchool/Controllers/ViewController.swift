

import UIKit
import EventKit



class ViewController: UIViewController {

    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var calendarView: CalendarView!
    @IBOutlet weak var datePicker: UIDatePicker!
    
    @IBOutlet weak var todaytomorrowSegment: UISegmentedControl!
    let appDelegate = UIApplication.shared.delegate as! AppDelegate

    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        self.view.backgroundColor = HelperClas.getAppColor()
        settingNavigationBar()
        self.sideMenuBtn.target = revealViewController()
        self.sideMenuBtn.action = #selector(self.revealViewController()?.revealSideMenu)
        
        todaytomorrowSegment.addTarget(self, action: #selector(self.indexChanged(_:)), for: .allEvents)

    }
    
    
    override func viewDidAppear(_ animated: Bool) {
        
        super.viewDidAppear(animated)
        loadCalendarViewWithSetting()
        eventsDataBindingToCalender()
        
      
    }
    
    
    // MARK : Events
    
    @IBAction func onValueChange(_ picker : UIDatePicker) {
      //  self.calendarView.setDisplayDate(picker.date, animated: true)
    }
    
    @IBAction func goToPreviousMonth(_ sender: Any) {
        self.calendarView.goToPreviousMonth()
        eventsDataBindingToCalender()
    }
    @IBAction func goToNextMonth(_ sender: Any) {
        self.calendarView.goToNextMonth()
        eventsDataBindingToCalender()
    }
    
    
     @objc func indexChanged(_ segmentedControl: UISegmentedControl) {
         
         var dayComponent    = DateComponents()
         // For removing one day (yesterday): -1
         let theCalendar     = Calendar.current
       
         
            if segmentedControl.selectedSegmentIndex == 0 {
               // showEventDetails(index: 0)
                dayComponent.day    = 0
            } else if segmentedControl.selectedSegmentIndex ==  1 {
               // showEventDetails(index: 1)
                dayComponent.day    = 1
            }
         let nextDate        = theCalendar.date(byAdding: dayComponent, to: Date())
         let format = DateFormatter()
         format.dateFormat = "yyyy-MM-dd"
         let dt = format.string(from: nextDate!)
         
         let selectEventList =  searchingEvent(selectDate: dt)
          print(selectEventList.count)
          if(selectEventList.count > 0){
              showSelectedDateEvents(eventlst: selectEventList)
          }
     }
    
    
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    
    func showEventDetails(index:Int) {
        let msg = index == 0 ? "Today Event Details" : "Tomorrow Event Details"
        let alert = UIAlertController(title: "Event", message: msg, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Okay", style: .cancel, handler: { _ in
             
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func eventsDataBindingToCalender() {
        
        for aevent in appDelegate.calendarEventList {
            let date = HelperClas.getTimeStampValueToReadableDate(timeStamp: aevent.timeStampDate)
            self.calendarView.selectDate(date)
        }
    }
    
    func settingNavigationBar() {
        // Navigation Bar background color
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = HelperClas.getLeftMenuSelectionColor()
        // setup title font color
        let titleAttribute = [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 25, weight: .bold), NSAttributedString.Key.foregroundColor: UIColor.white]
        appearance.titleTextAttributes = titleAttribute
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
    }
    func loadCalendarViewWithSetting() {
        
        let style = CalendarView.Style()
        style.cellShape                = .bevel(8.0)
        style.cellColorDefault         = UIColor.clear
        style.cellColorToday           = UIColor(red:1.00, green:0.84, blue:0.64, alpha:1.00)
        style.cellSelectedBorderColor  = UIColor(red:1.00, green:0.63, blue:0.24, alpha:1.00)
        //style.cellEventColor           = UIColor(red:1.00, green:0.63, blue:0.24, alpha:1.00)
        style.headerTextColor          = UIColor.gray
        
        style.cellTextColorDefault     = UIColor(red: 249/255, green: 180/255, blue: 139/255, alpha: 1.0)
        style.cellTextColorToday       = UIColor.orange
        style.cellTextColorWeekend     = UIColor(red: 237/255, green: 103/255, blue: 73/255, alpha: 1.0)
        style.cellColorOutOfRange      =  UIColor(red: 249/255, green: 226/255, blue: 212/255, alpha: 1.0)
            
        style.headerBackgroundColor    = UIColor.white
        style.weekdaysBackgroundColor  = UIColor.white
        style.firstWeekday             = .sunday
        
        style.locale                   = Locale(identifier: "en_US")
        
        style.cellFont = UIFont(name: "Helvetica", size: 20.0) ?? UIFont.systemFont(ofSize: 20.0)
        style.headerFont = UIFont(name: "Helvetica", size: 20.0) ?? UIFont.systemFont(ofSize: 20.0)
        style.weekdaysFont = UIFont(name: "Helvetica", size: 14.0) ?? UIFont.systemFont(ofSize: 14.0)
        
        calendarView.style = style
        calendarView.dataSource = self
        calendarView.delegate = self
        calendarView.direction = .horizontal
        calendarView.multipleSelectionEnable = false
        calendarView.marksWeekends = true
       // calendarView.isUserInteractionEnabled = false
        calendarView.backgroundColor =  UIColor(red: 252/255, green: 252/255, blue: 252/255, alpha: 1.0)
        
        
        let today = Date()
        var tomorrowComponents = DateComponents()
        tomorrowComponents.day = 1
        let tomorrow = self.calendarView.calendar.date(byAdding: tomorrowComponents, to: today)!
       // self.calendarView.selectDate(tomorrow)

//        #if KDCALENDAR_EVENT_MANAGER_ENABLED
//        self.calendarView.loadEvents() { error in
//            if error != nil {
//                let message = ""
//                let alert = UIAlertController(title: "Events Loading Error", message: message, preferredStyle: .alert)
//                alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: nil))
//              //  self.present(alert, animated: true, completion: nil)
//            }
//        }
//        #endif
        
        
        self.calendarView.setDisplayDate(today)
        self.datePicker.locale = self.calendarView.style.locale
        self.datePicker.timeZone = self.calendarView.calendar.timeZone
       // self.datePicker.setDate(today, animated: false)
    }
    
}


extension ViewController: CalendarViewDataSource {
    
      func startDate() -> Date {
          
          var dateComponents = DateComponents()
          dateComponents.month = -1
          let today = Date()
          let threeMonthsAgo = self.calendarView.calendar.date(byAdding: dateComponents, to: today)!
          return threeMonthsAgo
      }
      
      func endDate() -> Date {
          
          var dateComponents = DateComponents()
          dateComponents.month = 12
          let today = Date()
          let twoYearsFromNow = self.calendarView.calendar.date(byAdding: dateComponents, to: today)!
          return twoYearsFromNow
    
      }
    
}


extension ViewController: CalendarViewDelegate {
    
    func calendar(_ calendar: CalendarView, didSelectDate date : Date, withEvents events: [CalendarEvent]) {
           
       //  let tt = Calendar.startOfDay(date)
//         let ttt = Calendar.current.startOfDay(for: date)
//        let dfmatter = DateFormatter()
//        dfmatter.dateFormat = "yyyy-MM-dd"
//        let date1 = dfmatter.date(from: "\(date)")
        
       // let mytime = Date()
        let format = DateFormatter()
        format.dateFormat = "yyyy-MM-dd"
        let dt = format.string(from: date)
        print(format.string(from: date))
        
//        let date2 = format.date(from:dt)
//        let dtt = date2?.timeIntervalSince1970
//
//
//
//        let selectTimestamp = date.timeIntervalSince1970
//        let nextDateTimestamp = (date.addingTimeInterval(86400)).timeIntervalSince1970
//        let tomorrow = Date().addingTimeInterval(60 * 60 * 24)
//
//        print("\(selectTimestamp) Did Select: \(date) with \(nextDateTimestamp) events")
        
       let selectEventList =  searchingEvent(selectDate: dt)
        print(selectEventList.count)
        if(selectEventList.count > 0){
            showSelectedDateEvents(eventlst: selectEventList)
        }
           
       }
    
    func searchingEvent(selectDate: String)-> [CalendarModel] {
         
         
        let filteredList =  appDelegate.calendarEventList.filter { !$0.eventDate.contains(selectDate) }
      //  return filteredList
        var lst : [CalendarModel] = []
        appDelegate.calendarEventList.forEach{ aevent in
            if(String(aevent.eventDate) == selectDate){
                lst.append(aevent)
            }
        }
        return lst
        
    }
    
    func showSelectedDateEvents(eventlst: [CalendarModel]) {
        var info = ""
        eventlst.forEach{ event in
            info += "\(event.eventTitle ?? "")\n\(event.eventDate )\nTime- \(event.startTime ?? "") To \(event.endTime ?? "")\n\n"
        }
         
        let alert = UIAlertController(title: "Event Details", message: info, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .cancel, handler: { _ in
        }))
        self.present(alert, animated: true, completion: nil)
    }
       
       func calendar(_ calendar: CalendarView, didScrollToMonth date : Date) {
          // print(self.calendarView.selectedDates)
          // self.datePicker.setDate(date, animated: true)
       }
       
       
       func calendar(_ calendar: CalendarView, didLongPressDate date : Date, withEvents events: [CalendarEvent]?) {
           
           if let events = events {
               for event in events {
                   print("\t\"\(event.title)\" - Starting at:\(event.startDate)")
               }
           }
           
           let alert = UIAlertController(title: "Create New Event", message: "Message", preferredStyle: .alert)
           
           alert.addTextField { (textField: UITextField) in
               textField.placeholder = "Event Title"
           }
           
           let addEventAction = UIAlertAction(title: "Create", style: .default, handler: { (action) -> Void in
               let title = alert.textFields?.first?.text
              // self.calendarView.addEvent(title!, date: date)
           })
           
           let cancelAction = UIAlertAction(title: "Cancel", style: .destructive, handler: nil)
           
           alert.addAction(addEventAction)
           alert.addAction(cancelAction)
           
         //  self.present(alert, animated: true, completion: nil)
           
       }
    
}






