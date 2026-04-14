//
//  ViewController.swift
//  SQLite_Demo_01
//
//  Created by Macintosh on 23/01/26.

//
//  ViewController.swift
//  15_10_2025_Sqlite_Demo
//
//  Created by Vishal Jagtap on 22/01/26.
//

import UIKit

class ViewController: UIViewController {
    
    let dbHelper = DBHelper.shared
    var employees : [Employee] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
   /*     dbHelper.insertEmployeeRecords(empId: 11, empName: "Mayur")
       dbHelper.insertEmployeeRecords(empId: 12, empName: "Vaishnavi")
        dbHelper.insertEmployeeRecords(empId: 13, empName: "Aditi")
         dbHelper.insertEmployeeRecords(empId: 14, empName: "Snehal")
        dbHelper.insertEmployeeRecords(empId: 15, empName: "Saurabh")
*/
        
        print("-------------------------------")
     
        dbHelper.deleteEmployeeRecord(empId: 11)
        //        dbHelper.deleteEmployeeRecord(empId: 12)
        print("-------------------------------")
        employees = dbHelper.retriveEmployeeRecords()
        for eachEmployee in self.employees{
            print("emp id is : \(eachEmployee.empId) emp name is : \(eachEmployee.empName)")
        }
    }
}
