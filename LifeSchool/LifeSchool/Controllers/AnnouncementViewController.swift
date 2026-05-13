//
//  AnnouncementViewController.swift
//  LifeSchool
//
//

import UIKit

class AnnouncementViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {

    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    
    @IBOutlet weak var announcementTableView: UITableView!
       
    var announcementList: [NewsModel] = []
    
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
        
        announcementTableView.delegate = self
        announcementTableView.dataSource = self
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        announcementList = appDelegate.announcementList.sorted(by: {$0.startDate > $1.startDate})
        announcementTableView.reloadData()
        print("\(appDelegate.announcementList.count)")
      
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.revealViewController()?.gestureEnabled = true
    }
    
  
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int{
        
      return announcementList.count
       
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
        return "Latest"
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell =  tableView.dequeueReusableCell(withIdentifier: "cell")! as UITableViewCell
        let news =   announcementList[indexPath.row] as NewsModel
        let newsDate = HelperClas.getReadableDate(timeStamp: news.startDate)
        let info = "\(news.newsTitle ?? "")\n\(news.newsDescription ?? "") \n\(newsDate!)"

        cell.textLabel?.text = info
        cell.textLabel?.numberOfLines = 3
        cell.imageView?.image = UIImage(named:"news.png")
        DispatchQueue.main.async {
        }
        cell.imageView?.contentMode = .scaleAspectFit
        cell.imageView?.layer.cornerRadius = 15 // (cell.imageView?.bounds.width)! / 2
        cell.imageView?.clipsToBounds = true
        return cell
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 80
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
         
    }
    
}
