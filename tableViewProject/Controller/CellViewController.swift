//
//  JapanViewController.swift
//  tableViewProject
//
//  Created by Terence Win on 2025/10/16.
//

import UIKit

class CellViewController: UIViewController {
    
    var countryName: String?
    var imageName: String?
    
    @IBOutlet weak var countryLabel: UILabel!
    @IBOutlet weak var countryImage: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let imageName = imageName, let countryName = countryName{
            countryLabel.text = countryName
            countryImage.image = UIImage(named: imageName)
        }
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
