//
//  SettingsViewController.swift
//  CustomSideMenuiOSExample
//
//

import UIKit

class LinkViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    
    @IBOutlet weak var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var linkTableView: UITableView!
    
    var importantLink = ["https://www.lasahighschool.org/school/faculty-staff/faculty-staff-listing",
                         "https://www.lasahighschool.org/athletics",
                         "https://www.lasahighschool.org/students/clubs-organizations",
                         "https://www.lasahighschool.org/school/bell-schedules",
                         "https://www.lasahighschool.org/school/faculty-staff/faculty-office-hours",
                         "https://www.lasahighschool.org/students/course-guide",
                         "https://www.lasahighschool.org/about-us/principals-message"]
    var linkTitle = ["LASA Directory","Athletics","Clubs","Bell Schedules","Office Hours","Course Guide","LASA Principal's Message"]
    
    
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
        linkTableView.delegate = self
        linkTableView.dataSource = self
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
   
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.revealViewController()?.gestureEnabled = true
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int{
        
        return linkTitle.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell =  tableView.dequeueReusableCell(withIdentifier: "cell")! as UITableViewCell
        let event = linkTitle[indexPath.row] as String
              
        cell.textLabel?.text = event
        cell.textLabel?.numberOfLines = 3
        return cell
        
    }
    
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let instagramHandle = ""
        guard let url = URL(string: "\(importantLink[indexPath.row])")  else { return }
           if UIApplication.shared.canOpenURL(url) {
               if #available(iOS 10.0, *) {
                   UIApplication.shared.open(url, options: [:], completionHandler: nil)
               } else {
                   UIApplication.shared.openURL(url)
               }
           }
     }
    
    
}
