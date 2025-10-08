//
//  ViewController.swift
//  editableList
//
//  Created by Асылхан Дильназ on 01.10.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet var TextField1: UITextField!
    
    @IBOutlet var TextField2: UITextField!
    
    
    @IBOutlet var TextField3: UITextField!
    
    
    @IBOutlet var name: UILabel!
    
    @IBOutlet var surname: UILabel!
    
    @IBOutlet var phoneNumber: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func add(_ sender: Any) {
        
        let person = Person(name: TextField1.text!, surname: TextField2.text!, number: TextField3.text!)
        do {
            if let data = UserDefaults.standard.data(forKey: "Person") {
                
                var array = try JSONDecoder().decode([Person].self, from: data)
                
                array.append(person)
                
                let encodedata = try JSONEncoder().encode(array)
                
                UserDefaults.standard.set(encodedata, forKey: "Person")
            } else {
                let encodedata = try JSONEncoder().encode([person])
                UserDefaults.standard.set(encodedata, forKey: "Person")
            }
        } catch {
            print("unable to encode \(error)")
        }
        TextField1.text = ""
        TextField2.text = ""
        TextField3.text = ""
        
    }
    
}

