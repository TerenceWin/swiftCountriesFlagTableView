//
//  ViewController.swift
//  tableViewProject
//
//  Created by Terence Win on 2025/10/14.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource,  UITableViewDelegate{
    
    @IBOutlet weak var table: UITableView!
    
    struct Country{
        let imageName: String
        let countryName: String
    }
    
    let countries: [Country] = [
        Country(imageName: "brazil", countryName: "Brazil"),
        Country(imageName: "japan", countryName: "Japan"),
        Country(imageName: "china", countryName: "China"),
        Country(imageName: "uk", countryName: "United Kingdoms"),
        Country(imageName: "us", countryName: "United States"),
        Country(imageName: "newZealand", countryName: "New Zealand"),
        Country(imageName: "india", countryName: "India"),
        Country(imageName: "myanmar", countryName: "Myanmar")
    ]
    
    var segueValue: Country?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.dataSource = self
        table.delegate = self
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return countries.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let country = countries[indexPath.row]
        let cell = table.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! CustomerTableViewCell
        cell.imageViewName.image = UIImage(named: country.imageName)
        cell.flagLabel.text = country.countryName
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt
                   indexPath: IndexPath){
        let country = countries[indexPath.row]
        self.performSegue(withIdentifier: "goToCellVC", sender: country)

    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToCellVC"{
            let destinationVC = segue.destination as! CellViewController
            
            if let country = sender as? Country{
                destinationVC.imageName = country.imageName
                destinationVC.countryName = country.countryName
            }
        }
        
    }
}

