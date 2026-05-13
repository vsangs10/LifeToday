//
//  AdminViewController.swift
//  LifeSchool
//
//

import UIKit

class AdminViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    
    @IBOutlet weak var adminTableView: UITableView!
    
    var adminOptions = ["Add Event", "Add News", "Add Announcement", ""]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = HelperClas.getAppColor()
        // Navigation Bar background color
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = HelperClas.getLeftMenuSelectionColor()
        // setup title font color
        let titleAttribute = [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 25, weight: .bold), NSAttributedString.Key.foregroundColor: UIColor.white]
        appearance.titleTextAttributes = titleAttribute
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
                
        adminTableView.delegate = self
        adminTableView.dataSource = self
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
    }
    
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int{
        
        return adminOptions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell =  tableView.dequeueReusableCell(withIdentifier: "cell")! as UITableViewCell
        let title = adminOptions[indexPath.row]
        cell.textLabel?.text = title
        return cell
        
    }
    
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if (indexPath.row == 0) {
            addNewEvent()
        } else if (indexPath.row == 1) {
            addNews()
        } else if (indexPath.row == 2) {
            addNewAnnouncement()
            
        } else {
          
        }
        
    }
    
    
    func addNewEvent() {
        
        let alert = UIAlertController(title: "Event", message: "Add Event", preferredStyle: .alert)
        alert.addTextField { (textField) in
            textField.placeholder = "Enter Event Title"
        }
        
        alert.addTextField { (textField) in
            textField.placeholder = "Enter News Date(MM/DD/YYYY)"
        }
        
        alert.addTextField { (textField) in
            textField.placeholder = "Event Starting Time"
        }
        alert.addTextField { (textField) in
            textField.placeholder = "Event End Time"
        }
        
        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak alert] (_) in
            let eventTitleTextField = alert?.textFields![0] // Force unwrapping because we know it exists.
            let dateTextField = alert?.textFields![1]
            let startTimeTextField = alert?.textFields![2]
            let endTimeTextField = alert?.textFields![2]
          
            var aEvent = CalendarModel()
            aEvent.id = "\(Int.random(in: 1000..<10000))"
            aEvent.eventTitle = "\(eventTitleTextField?.text ?? "No Title")"
            aEvent.timeStampDate =  TimeInterval(HelperClas.stringDateToTimeStampValue(stringDate:"\(dateTextField?.text ?? "")"))
            aEvent.startTime = "\(startTimeTextField?.text ?? "  ")"
            aEvent.endTime = "\(endTimeTextField?.text ?? "  ")"
            
            FirebaseDataService().addNewEventToServer(aEvent)
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
             
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    
    
    
    func addNews() {
        
        let alert = UIAlertController(title: "News", message: "Add New News", preferredStyle: .alert)
         alert.addTextField { (textField) in
             textField.placeholder = "Enter News Title"
         }
        alert.addTextField { (textField) in
            textField.placeholder = "Enter News Description"
        }
        alert.addTextField { (textField) in
            textField.placeholder = "Enter News Date(MM/DD/YYYY)"
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
        }))

        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak alert] (_) in
            let titleTextField = alert?.textFields![0] // Force unwrapping because we know it exists.
            let descriptionTextField = alert?.textFields![1]
            let dateTextField = alert?.textFields![2]
            
            var aNewsModel = NewsModel()
            aNewsModel.id = "\(Int.random(in: 100000..<1000000))"
            aNewsModel.newsTitle = "\(titleTextField?.text ?? "No Title")"
            aNewsModel.newsDescription =  "\(descriptionTextField?.text ?? "  ")"
            aNewsModel.startDate = TimeInterval(HelperClas.stringDateToTimeStampValue(stringDate:"\(dateTextField?.text ?? "")"))
            aNewsModel.endDate = TimeInterval(HelperClas.stringDateToTimeStampValue(stringDate:"\(dateTextField?.text ?? "")"))
            
            FirebaseDataService().addNewNewsToServer(aNewsModel)
            
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    
    func addNewAnnouncement() {
        
        let alert = UIAlertController(title: "Announcement", message: "Add Announcement", preferredStyle: .alert)
         alert.addTextField { (textField) in
             textField.placeholder = "Enter Title"
         }
        alert.addTextField { (textField) in
            textField.placeholder = "Enter Description"
        }
        alert.addTextField { (textField) in
            textField.placeholder = "Enter Date(MM/DD/YYYY)"
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
        }))

        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak alert] (_) in
            let titleTextField = alert?.textFields![0] // Force unwrapping because we know it exists.
            let descriptionTextField = alert?.textFields![1]
            let dateTextField = alert?.textFields![2]
            
            let aNewsModel = NewsModel()
            aNewsModel.id = "\(Int.random(in: 100000..<1000000))"
            aNewsModel.newsTitle = "\(titleTextField?.text ?? "No Title")"
            aNewsModel.newsDescription =  "\(descriptionTextField?.text ?? "  ")"
            aNewsModel.startDate = TimeInterval(HelperClas.stringDateToTimeStampValue(stringDate:"\(dateTextField?.text ?? "")"))
            aNewsModel.endDate = TimeInterval(HelperClas.stringDateToTimeStampValue(stringDate:"\(dateTextField?.text ?? "")"))
            
            FirebaseDataService().addNewAnnouncementToServer(aNewsModel)
            
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
}
