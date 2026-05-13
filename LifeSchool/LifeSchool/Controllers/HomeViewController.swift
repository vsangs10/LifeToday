//
//  ViewController.swift
//  CustomSideMenuiOSExample
//
//

import UIKit



class HomeViewController: UIViewController {
    
    
   
    
    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    
        // @IBOutlet weak var newsButton
    @IBOutlet weak var instagramLinkImageView: UIImageView!
    
    @IBOutlet weak var logoImageView: UIImageView!
    
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        // Navigation Bar background color
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = HelperClas.getLeftMenuSelectionColor()
        // setup title font color
        let titleAttribute = [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 25, weight: .bold), NSAttributedString.Key.foregroundColor: UIColor.white]
        appearance.titleTextAttributes = titleAttribute
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
                
        self.view.backgroundColor = HelperClas.getAppColor()
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(tappedOnInstagramLogo(tapGestureRecognizer:)))
        instagramLinkImageView.isUserInteractionEnabled = true
        instagramLinkImageView.addGestureRecognizer(tapGestureRecognizer)
        logoImageView.contentMode = .scaleToFill
        logoImageView.layer.cornerRadius = 20
        logoImageView.clipsToBounds = true
        
        let adminGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(loaAdminViewTapped(tapGestureRecognizer:)))
        logoImageView.isUserInteractionEnabled = true
        logoImageView.addGestureRecognizer(adminGestureRecognizer)
        
    }
    
    
    @objc func tappedOnInstagramLogo(tapGestureRecognizer: UITapGestureRecognizer)
    {
        let instagramHandle = ""
        guard let url = URL(string: "https://instagram.com/lasahighschool/\(instagramHandle)")  else { return }
        if UIApplication.shared.canOpenURL(url) {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
    }
  
    @objc func timeCounter() {
         timeTracker += 1
        if(timeTracker >= 15){
            touchCounter = 0
            timeTracker = 0
            timer.invalidate()
        }
        print("\(touchCounter), counter \(timeTracker)")
    }
    
    var timeTracker = 0
    var touchCounter = 0
    var timer = Timer()
    
    @objc func loaAdminViewTapped(tapGestureRecognizer: UITapGestureRecognizer) {
        
        if(touchCounter == 0){
            touchCounter = 1
           timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(timeCounter), userInfo: nil, repeats: true)
        }else {
            touchCounter += 1
        }
        
        if touchCounter == 10 {
            timer.invalidate()
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "adminvc")
            touchCounter = 0
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}
