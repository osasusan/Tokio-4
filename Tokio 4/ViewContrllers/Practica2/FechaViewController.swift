//
//  FechaViewController.swift
//  Tokio 4
//
//  Created by Osasu sanchez on 11/1/26.
//

import Foundation

import UIKit
class FechaViewController : UIViewController {
    @IBOutlet weak var lbTxt: UILabel!
    
    @IBOutlet weak var lbEdadJubilacion: UILabel!
    
    @IBOutlet weak var dtFecha: UIDatePicker!
    var edadNacimiento: Date?
    let edadJubilacion = 65
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        lbTxt.text = "Fecha de nacimiento:"
        lbTxt.sizeToFit()
        
        dtFecha.maximumDate = Date()
        
    }
    
    @IBAction func btComprobacion(_ sender: UIButton) {
        
      let FechaNacimiento = dtFecha.date
        
    let calendario = Calendar.current
        
        let edad = calendario.dateComponents([.year], from: FechaNacimiento, to: Date()).year ?? 0
        
        let añosRestantes = edadJubilacion - edad
        
        
        if añosRestantes >= 0{
            lbEdadJubilacion.text = " Te faltan todabia \(edadJubilacion - edad)"
        }else{
        
            lbEdadJubilacion.text = "Ya va siendo hora de colgar las botas 🥾"
        }
    }
    
    
}
