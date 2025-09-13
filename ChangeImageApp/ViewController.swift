//
//  ViewController.swift
//  ChangeImageApp
//
//  Created by Jaja Chung on 2025/9/8.
//

import UIKit

class ViewController: UIViewController {

    let HomePageImageNames: [String] = [
        "HomePageImage1", "HomePageImage2", "HomePageImage3",
    ]
    let HomePageLabelTexts: [String] = [
        "名廚獲得榮譽獎章", "餐廳為著名機構舉辦宴會", "第十家分店於年底開幕",
    ]

    let MenuImage1ImageNames: [String] = [
        "Main1", "Combo1", "Dessert1"
    ]
    let MenuImage2ImageNames: [String] = [
        "Main2", "Combo2", "Dessert2"
    ]
    let MenuImage3ImageNames: [String] = [
        "Main3", "Combo3", "Dessert3"
    ]
    let MenuImage4ImageNames: [String] = [
        "Main4", "Combo4", "Dessert4"
    ]
    
    let MenuLabel1FoodNames: [String] = [
        """
        Ramen Bianca di Neve 
        €12.50
        """,
        """
        Duo Latte & Patatine 
        €9.50
        """,
        """
        Rotolo alla Frutta & Budino Caramello 
        €8.50
        """
    ]

    let MenuLabel2FoodNames: [String] = [
        """
        Panino di Carne Ricca 
        €12.00
        """,
        """
        Torta al Formaggio & Duo Drink 
        €10.00
        """,
        """
        Torta al Cioccolato Fondente 
        €6.50
        """
    ]

    let MenuLabel3FoodNames: [String] = [
        """
        Udon Dorato 
        €11.00
        """,
        """
        Basco Dolce e Cappuccino 
        €8.50
        """,
        """
        Toast al Miele e Burro 
        €7.00
        """
    ]

    let MenuLabel4FoodNames: [String] = [
        """
        Spaghetti alla Mentaiko 
        €13.00
        """,
        """
        Set Dolce Starbucks 
        €12.00
        """,
        """
        Pain Perdu Classico 
        €6.50
        """
    ]
    @IBOutlet weak var HomePageImage: UIImageView!
    @IBOutlet weak var HomePageLabel: UILabel!
    @IBOutlet weak var HomePageImageControl: UIPageControl!

    @IBOutlet weak var LeftArrowButton: UIButton!
    @IBOutlet weak var RightArrowButton: UIButton!

    @IBOutlet weak var MenuSegmentedControl: UISegmentedControl!

    @IBOutlet weak var MenuImage1: UIImageView!
    @IBOutlet weak var MenuImage2: UIImageView!
    @IBOutlet weak var MenuImage3: UIImageView!
    @IBOutlet weak var MenuImage4: UIImageView!

    @IBOutlet weak var MenuLabel1: UITextView!
    @IBOutlet weak var MenuLabel2: UITextView!
    @IBOutlet weak var MenuLabel3: UITextView!
    @IBOutlet weak var MenuLabel4: UITextView!

    var currentIndex: Int = 0
    var MenuIndex: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        //讓SegmentedControl在畫面一開始就停留在0
        MenuSegmentedControl.selectedSegmentIndex = 0
        
        
        let ProgressTime = UIPageControlTimerProgress(preferredDuration: 5)
        HomePageImageControl.progress = ProgressTime
        ProgressTime.resetsToInitialPageAfterEnd = true
        ProgressTime.resumeTimer()
        
    }

    func UpdateHomePageImage() {
        HomePageImage.image = UIImage(named: HomePageImageNames[currentIndex])
        HomePageLabel.text = HomePageLabelTexts[currentIndex]
        HomePageImageControl.currentPage = currentIndex

    }

    @IBAction func HomePageImageChange(_ sender: Any) {
        currentIndex = HomePageImageControl.currentPage
        UpdateHomePageImage()
    }

    @IBAction func NextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func PreImageChang(_ sender: Any) {
        currentIndex =
            (currentIndex - 1 + HomePageImageNames.count)
            % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func RightSwipePreImageChang(_ sender: Any) {
        currentIndex =
            (currentIndex - 1 + HomePageImageNames.count)
            % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func LeftSwipeNextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage()
    }

    func ChangeMenu() {
        MenuImage1.image = UIImage(named: MenuImage1ImageNames[MenuIndex])
        MenuLabel1.text = MenuLabel1FoodNames[MenuIndex]

        MenuImage2.image = UIImage(named: MenuImage2ImageNames[MenuIndex])
        MenuLabel2.text = MenuLabel2FoodNames[MenuIndex]

        MenuImage3.image = UIImage(named: MenuImage3ImageNames[MenuIndex])
        MenuLabel3.text = MenuLabel3FoodNames[MenuIndex]
        
        MenuImage4.image = UIImage(named: MenuImage4ImageNames[MenuIndex])
        MenuLabel4.text = MenuLabel4FoodNames[MenuIndex]
    }

    @IBAction func ChangeMenuSegmented(_ sender: Any) {
        //把分段控制器（UISegmentedControl）目前被選中的 segment 的索引值，存到 MenuIndex 這個變數裡。
        MenuIndex = MenuSegmentedControl.selectedSegmentIndex
        ChangeMenu()
    }
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!

}
