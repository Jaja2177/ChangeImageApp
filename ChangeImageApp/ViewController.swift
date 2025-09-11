//
//  ViewController.swift
//  ChangeImageApp
//
//  Created by Jaja Chung on 2025/9/8.
//

import UIKit

class ViewController: UIViewController {

    let HomePageImageNames: [String] = ["HomePageImage1", "HomePageImage2", "HomePageImage3"]
    let HomePageLabelTexts: [String] = ["名廚獲得榮譽獎章", "餐廳為著名機構舉辦宴會", "第十家分店於年底開幕"]
    let NoodleMenuImageNames1: [String] = ["Noodle1", "Noodle2", "Noodle3"]
    let NoodleMenuLabelTexts1: [String] = ["麵1", "麵2", "麵3"]
    
    let NoodleMenuImageNames2: [String] = ["Noodle1", "Noodle2", "Noodle3"]
    let NoodleMenuLabelTexts2: [String] = ["麵1", "麵2", "麵3"]
    
    let NoodleMenuImageNames3: [String] = ["Noodle1", "Noodle2", "Noodle3"]
    let NoodleMenuLabelTexts3: [String] = ["麵1", "麵2", "麵3"]
    
    @IBOutlet weak var HomePageImage: UIImageView!
    @IBOutlet weak var HomePageLabel: UILabel!
    @IBOutlet weak var HomePageImageControl: UIPageControl!
        
    @IBOutlet weak var LeftArrowButton: UIButton!
    @IBOutlet weak var RightArrowButton: UIButton!
    
    @IBOutlet weak var MenuSegmentedControl: UISegmentedControl!
    
    @IBOutlet weak var MenuImage1: UIImageView!
    @IBOutlet weak var MenuImage2: UIImageView!
    @IBOutlet weak var MenuImage3: UIImageView!
    
    @IBOutlet weak var MenuLabel1: UILabel!
    @IBOutlet weak var MenuLabel2: UILabel!
    @IBOutlet weak var MenuLabel3: UILabel!
    
    
    var currentIndex: Int = 0
    var MenuIndex: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        //讓Button中文字的大小不會動態調整
        LeftArrowButton.titleLabel?.adjustsFontSizeToFitWidth = false
        LeftArrowButton.titleLabel?.adjustsFontForContentSizeCategory = false

        RightArrowButton.titleLabel?.adjustsFontSizeToFitWidth = false
        RightArrowButton.titleLabel?.adjustsFontForContentSizeCategory = false
    }

    func UpdateHomePageImage () {
        HomePageImage.image = UIImage(named: HomePageImageNames[currentIndex])
        HomePageLabel.text = HomePageLabelTexts[currentIndex]
        HomePageImageControl.currentPage = currentIndex
        
    }
    func ChangeMenuImage () {
        MenuImage1.image = UIImage(named: NoodleMenuImageNames1[MenuIndex])
        MenuLabel1.text = NoodleMenuLabelTexts1[MenuIndex]
        
        MenuImage2.image = UIImage(named: NoodleMenuImageNames2[MenuIndex])
        MenuLabel2.text = NoodleMenuLabelTexts2[MenuIndex]
        
        MenuImage1.image = UIImage(named: NoodleMenuImageNames2[MenuIndex])
        MenuLabel1.text = NoodleMenuLabelTexts2[MenuIndex]
        
    }

    @IBAction func HomePageImageChange(_ sender: Any) {
        currentIndex = HomePageImageControl.currentPage
        UpdateHomePageImage ()
    }
    
    @IBAction func NextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage ()
    }
    
    @IBAction func PreImageChang(_ sender: Any) {
        currentIndex = (currentIndex - 1 + HomePageImageNames.count) % HomePageImageNames.count
        UpdateHomePageImage ()
    }
    
    @IBAction func RightSwipePreImageChang(_ sender: Any) {
        currentIndex = (currentIndex - 1 + HomePageImageNames.count) % HomePageImageNames.count
        UpdateHomePageImage ()
    }
    
    @IBAction func LeftSwipeNextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage ()
    }
    @IBAction func ChangeMenuSegmented(_ sender: Any) {
        MenuIndex = MenuSegmentedControl.selectedSegmentIndex
        ChangeMenuImage()
    }
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!
    
}
