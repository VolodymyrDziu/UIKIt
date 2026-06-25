//
//  ViewController.swift
//  UIKChecklist
//
//  Created by Volodymyr Dziubenko on 20.06.2026.
//

import UIKit
/*
    Example paterna of Delegate
 Data source - vidpovidae za zapovnennya table of data
 Delegate - vidpovidae of select
 override metod yakiy perepiysue metod  bat'kivskogo classu
 */
protocol DataSorsProtocol {
    func numberOfROWS() -> Int
    func textForRow(_ row: Int) -> String
}

class DataSors: DataSorsProtocol {
    func numberOfROWS() -> Int {
        return 10
    }
    
    func textForRow(_ row: Int) -> String {
        return "Row text \(row)"
    }
}


class TableView {
    var delegate: DataSorsProtocol?
    
    func create() {
        if (delegate != nil) {
            for row in 0..<delegate!.numberOfROWS() {
                print(delegate!.textForRow(row))
            }
        }
    }
}


class ChecklistViewController: UITableViewController {
    
    let mainLabel: UILabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        
       
        let dataSors = DataSors()
        let table = TableView()
        table.delegate = dataSors
        table.create()
    }


    //MARK: standart metods for table of rows, sections Data Source
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    // section have yourself title
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Section title: \(section)"
    }
    
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "checklistitem", for: indexPath) as! CheckmarkCell
        cell.label.text = "Cell for section: \(indexPath.section), cell: \(indexPath.row)"
        
        return cell
    }
    
    //MARK: Table View Delegate
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let cell = tableView.cellForRow(at: indexPath) {
            if cell.accessoryType == .none {
                cell.accessoryType = .checkmark
            } else {
                cell.accessoryType = .none
            }
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

