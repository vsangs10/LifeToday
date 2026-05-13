//
//  BooksViewController.swift
//  CustomSideMenuiOSExample
//
//

import UIKit

class GalleryViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet var addPhotoButton: UIButton!
    @IBOutlet var viewPhotoButton : UIButton!
    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var galleryCcollectionView: UICollectionView!

    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
         
        self.view.backgroundColor = HelperClas.getAppColor()
        navigationController?.navigationBar.barTintColor = HelperClas.getAppNavColor()
        galleryCcollectionView.delegate = self
        galleryCcollectionView.dataSource = self
        setupUI()
        
        galleryCcollectionView.register(UINib(nibName: "GalleryCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "cell")

        
        sideMenuBtn.target = self.revealViewController()
        sideMenuBtn.action = #selector(self.revealViewController()?.revealSideMenu)
    }
    
    func setupUI()  {
        addPhotoButton.layer.cornerRadius = 15
        addPhotoButton.isHidden = true
        viewPhotoButton.layer.cornerRadius = 15
        viewPhotoButton.addTarget(self, action: #selector(viewPhotoButtonAction), for: .allTouchEvents)
    }
    
    @objc func viewPhotoButtonAction(sender: UIButton){
        
        
        let url = URL(string:"https://drive.google.com/drive/folders/1-eHJCw03B45iRGamPi0yBsNFGr7NkxKk?usp=sharing")!
        UIApplication.shared.openURL(url)
       
    }
    
    func collectionView(_ collectionView: UICollectionView,        numberOfItemsInSection section: Int) -> Int {
        
         return 21
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            let width  = view.frame.width
            return CGSize(width: width, height: width)
        }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
    //
    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! GalleryCollectionViewCell
    // return card
        
        let imgName = "\(Int.random(in: 1..<22)).jpeg"
        cell.imageView?.image = UIImage(named:imgName )
        cell.imageView.contentMode = .scaleAspectFit
      //  cell.imageLabel?.text = ""
        cell.layer.borderColor = UIColor.black.cgColor
        cell.layer.borderWidth = 1
        cell.layer.cornerRadius = 8
        return cell
    }
    
    // change background color when user touches cell
    func collectionView(_ collectionView: UICollectionView, didHighlightItemAt indexPath: IndexPath) {
        let cell = collectionView.cellForItem(at: indexPath)
        cell?.backgroundColor = UIColor.systemPink
    }
    
    // change background color back when user releases touch
    func collectionView(_ collectionView: UICollectionView, didUnhighlightItemAt indexPath: IndexPath) {
        let cell = collectionView.cellForItem(at: indexPath)
        cell?.backgroundColor = HelperClas.getAppColor()
    }
    
}
