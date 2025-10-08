//
//  PersonViewController.swift
//  editableList
//
//  Created by Асылхан Дильназ on 08.10.2025.
//

import UIKit

class PersonViewController: UIViewController {

    
    @IBOutlet var name: UILabel!
    
    
    @IBOutlet var surname: UILabel!
    
    
    @IBOutlet var phoneNumber: UILabel!
    
    
    @IBOutlet var Textfield1: UITextField!
    
    
    @IBOutlet var Textfield2: UITextField!
    
    
    @IBOutlet var Textfield3: UITextField!
    
    var person = Person(name: "", surname: "", number: "")
    
    var index = 0
    
    var arrayPerson: [Person] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        Textfield1.text = person.name
        Textfield2.text = person.surname
        Textfield3.text = person.number

        // Do any additional setup after loading the view.
    }
    
    @IBAction func edit(_ sender: Any) {
        let newPerson = Person(name: Textfield1.text!, surname: Textfield2.text!, number: Textfield3.text!)
        arrayPerson[index] = newPerson
        
        do {
            let encodedata = try JSONEncoder().encode(arrayPerson)
            
            UserDefaults.standard.set(encodedata, forKey: "Person")
        } catch {
            print("unable to encode \(error)")
        }
        Textfield1.text = ""
        Textfield2.text = ""
        Textfield3.text = ""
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
