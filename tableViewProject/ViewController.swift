//
//  ViewController.swift
//  tableViewProject
//
//  Created by Terence Win on 2025/10/14.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource{

    @IBOutlet weak var table: UITableView!
    
    struct Country{
        let imageName: String
        let countryName: String
    }
    
    let countries: [Country] = [
        Country(imageName: "japan", countryName: "Japan"),
        Country(imageName: "brazil", countryName: "Brazil"),
        Country(imageName: "china", countryName: "China"),
        Country(imageName: "india", countryName: "India"),
        Country(imageName: "us", countryName: "United States"),
        Country(imageName: "uk", countryName: "United Kingdom"),
        Country(imageName: "newZealand", countryName: "New Zealand"),
        Country(imageName: "myanmar", countryName: "Myanmar"),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.dataSource = self
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return countries.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let country = countries[indexPath.row]
        if indexPath.row == 0 {
            let cell = table.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! CustomTableViewCell
            cell.flagImageView.image = UIImage(named: country.imageName)
            cell.flagCountryLabel.text = "Random Strings"
            return cell
        }
        
        let cell = table.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! CustomTableViewCell
        cell.flagImageView.image = UIImage(named: country.imageName)
        cell.flagCountryLabel.text = country.countryName
        return cell
    }
    

}

