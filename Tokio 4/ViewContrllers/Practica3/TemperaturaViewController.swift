//
//  TemperaturaViewController.swift
//  Tokio 4
//
//  Created by Osasu sanchez on 12/1/26.
//

import Foundation
import UIKit

class TemperaturaViewController: UIViewController {
    @IBOutlet weak var lbTemperatura: UILabel!
    @IBOutlet weak var slChangeTemp: UISlider!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        slChangeTemp.minimumValue = -10
        slChangeTemp.maximumValue = 40
        lbTemperatura.text = "-- ºC"
    }
    
    @IBAction func encederFiesta(_ sender: UISwitch) {
        
        if sender.isOn {
            slChangeTemp.isHidden = false
        }else {
            slChangeTemp.isHidden = true
        }
    }
    @IBAction func chageTemp(_ sender: Any) {
       
        lbTemperatura.text = "\(Int(slChangeTemp.value))ºC"
    }
}
