//
//  MoviesViewController.swift
//  CustomSideMenuiOSExample
//
//

import UIKit


class CalenderEventViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet var sideMenuBtn: UIBarButtonItem!

    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    
    @IBOutlet weak var eventTableView: UITableView!
    
  
    
    var eventList: [CalendarModel] = []
    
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
                
        
        self.sideMenuBtn.target = revealViewController()
        self.sideMenuBtn.action = #selector(self.revealViewController()?.revealSideMenu)
        
        eventList = appDelegate.calendarEventList.sorted(by: {$0.timeStampDate > $1.timeStampDate})
       
        
        eventTableView.delegate = self
        eventTableView.dataSource = self
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
       // self.revealViewController()?.gestureEnabled = false
        //        self.navigationController?.title = "Today Top Albums"

    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.revealViewController()?.gestureEnabled = true
    }
    
  
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int{
        
        return eventList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell =  tableView.dequeueReusableCell(withIdentifier: "cell")! as UITableViewCell
        let event = eventList[indexPath.row] as CalendarModel
        let eventDate = HelperClas.getReadableDate(timeStamp: event.timeStampDate)
        
        let info = "\(event.eventTitle ?? "")\n\(eventDate ?? "")\nTime- \(event.startTime ?? "") To \(event.endTime ?? "")"
         
        
        cell.textLabel?.text = info
        cell.textLabel?.numberOfLines = 3
        
//        cell.imageView?.sd_setImage(with: URL( string:album.photo ?? ""), placeholderImage: UIImage(named: "nophoto-100") )
        DispatchQueue.main.async {
                             
        }

        cell.imageView?.image = UIImage(named:"calendar-64")
        cell.imageView?.contentMode = .scaleAspectFit
        cell.imageView?.layer.cornerRadius = 15
        cell.imageView?.clipsToBounds = true
        
        return cell
        
    }
    
    
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
        return "Events"
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 110
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
         
    }
    
}
