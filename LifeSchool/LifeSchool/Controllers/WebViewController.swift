//
//  WebViewController.swift
//  LifeSchool
//
//

import Foundation
import WebKit


class WebViewController: UIViewController, WKNavigationDelegate {
    
    
    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    
    @IBOutlet weak var webView: WKWebView!
    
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
          
        webView.navigationDelegate = self
        let url = URL(string: "https://docs.google.com/forms/d/e/1FAIpQLSeG3psu3NqbY1ny-sqHiijSrkYvgSyaAaxsCxdYmo9JiYPPkA/viewform?usp=sf_link")!
       
        
    
        webView.load(URLRequest(url: url))
        webView.allowsBackForwardNavigationGestures = true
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
    
    
}
