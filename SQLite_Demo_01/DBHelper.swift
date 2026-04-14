////
//  DBHelper.swift
//  15_10_2025_Sqlite_Demo
//
//  Created by Vishal Jagtap on 22/01/26.
//

import Foundation
import SQLite3

final class DBHelper{
    
    static let shared = DBHelper()
    var dbName = "ios_db_1"
    var db : OpaquePointer?
    
    private init(){
       db = createDatabase()
       createTable()
    }
    
    func createDatabase() -> OpaquePointer?{
        
        let fileUrl = try! FileManager.default.url(for: .documentDirectory,
                                                   in: .userDomainMask,
                                                   appropriateFor: nil,
                                                   create: true).appending(component: dbName)
        
        if sqlite3_open(fileUrl.path(),&db) == SQLITE_OK{
            print("database is created successfully -- \(fileUrl.path())")
            return db
        }else{
            print("database creation failed")
            return nil
        }
    }
    
    func createTable(){
        let createQueryString = "CREATE TABLE IF NOT EXISTS Employee(EmpId INTEGER,EmpName TEXT);"
        var createStatement : OpaquePointer?
        
        if sqlite3_prepare_v2(db,
                              createQueryString,
                              -1,
                              &createStatement,
                              nil) == SQLITE_OK{
            print("The create table query is prepared successfully")
            
            if sqlite3_step(createStatement) == SQLITE_DONE{
                print("Employee Table Creation is successful")
            }else{
                print("Employee Table creation is unsuccessful")
            }
        }else{
            print("The create table query preparation is unsuccessful")
        }
        
        sqlite3_finalize(createStatement)
    }
    
    func insertEmployeeRecords(empId : Int, empName : String){
        let insertQueryString = "INSERT INTO Employee(EmpId,EmpName) values(?,?);"
        var insertStatement : OpaquePointer?
    
        if sqlite3_prepare_v2(db,
                              insertQueryString,
                              -1,
                              &insertStatement,
                              nil) == SQLITE_OK{
            
            print("insert statement preparation is successful")
            sqlite3_bind_int(insertStatement, 1, Int32(empId))
            sqlite3_bind_text(insertStatement,
                              2,
                              (empName as NSString).utf8String,
                              -1,
                              nil)
            if sqlite3_step(insertStatement) == SQLITE_DONE{
                print("the employee record has been succesfully insert")
            }else{
                print("the employee record has insertion has failed")
            }
        }else{
            print("insert statement preparation is unsuccessful")
        }
        sqlite3_finalize(insertStatement)
    }
    
    func retriveEmployeeRecords() -> [Employee]{
        var employees : [Employee] = []
        let selectQueryString = "SELECT * FROM Employee;"
        var retriveStatement : OpaquePointer?
        
        if sqlite3_prepare_v2(db,
                              selectQueryString,
                              -1,
                              &retriveStatement,
                              nil) == SQLITE_OK{
            print("Retrive Statement Prepared Successfully!")
            
            while(sqlite3_step(retriveStatement) == SQLITE_ROW){
                let extractedEmpId = sqlite3_column_int(retriveStatement,
                                                        Int32(0))
                let extractedEmpName = sqlite3_column_text(retriveStatement,
                                                           Int32(1))
                
                let extractedEmpNameString = String(cString: extractedEmpName!)         //covert UInt8 to String
                
                let newEmployee = Employee(empId: Int(extractedEmpId),
                                           empName: extractedEmpNameString)
                
                employees.append(newEmployee)
            }
        }else{
            print("Retrive Statement Preparation unsuccessful")
        }
        return employees
    }
    
    func deleteEmployeeRecord(empId : Int){
        let deleteQueryString = "DELETE FROM Employee where empId = ?;"
        var deleteStatement : OpaquePointer?
        
        if sqlite3_prepare_v2(db,
                              deleteQueryString,
                              -1,
                              &deleteStatement,
                              nil) == SQLITE_OK{
            print("delete query preparation successful")
            
            sqlite3_bind_int(deleteStatement, 1, Int32(empId))
            
            if sqlite3_step(deleteStatement) == SQLITE_DONE{
                print("Employee record deletion succesful")
            }else{
                print("record not deleted")
            }
        }else{
            print("Delete Query Preparation is unsuccessful")
        }
       sqlite3_finalize(deleteStatement)
    }
}
