//
//  FormularioViewContrller.swift
//  Tokio 4
//
//  Created by Osasu sanchez on 11/1/26.
//

import UIKit

class FormularioViewContrller: UIViewController {
    
    @IBOutlet weak var lbSurname: UITextField!
    @IBOutlet weak var lbName: UITextField!
    
    @IBOutlet weak var lbConbinacion: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
    }
    
    @IBAction func btConbination(_ sender: UIButton) {
        
        if lbName.text == "" || lbSurname.text == "" {
            
            lbConbinacion.text = "No hay datos"
            lbConbinacion.textColor = .red
            
        }else {
            lbConbinacion.textColor = .black
            lbConbinacion.text = "Hola \(lbName.text!) \(lbSurname.text!)"
        }
    }
    
}
