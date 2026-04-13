//
//  HomeViewController.swift
//  HomeSphere
//
//  Created by CU_Student21 on 09/04/26.
//

import UIKit
import FirebaseDatabase

class HomeViewController: UIViewController {

    var ref: DatabaseReference!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Initialize Firebase reference
        ref = Database.database().reference()
    }
    
    // MARK: - Bulb Toggle Functions
    
    @IBAction func living_b1(_ sender: UIButton) {
        toggleBulb(path: "Bulb_Status1")
    }
    
    @IBAction func bed_b2(_ sender: UIButton) {
        toggleBulb(path: "Bulb_Status2")
    }
    
    @IBAction func kitchen_b3(_ sender: UIButton) {
        toggleBulb(path: "Bulb_Status3")
    }
    
    @IBAction func guest_b4(_ sender: UIButton) {
        toggleBulb(path: "Bulb_Status4")
    }
    
    // MARK: - Brightness Slider
    
    @IBAction func brightness_sld(_ sender: UISlider) {
        let brightnessValue = Int(sender.value)
        
        ref.child("HomeSphere")
            .child("Home_Light")
            .child("Bulb_Brightness")
            .setValue(brightnessValue)
        
        print("Brightness set to \(brightnessValue)")
    }
    
    // MARK: - Helper Function
    
    func toggleBulb(path: String) {
        
        let bulbRef = ref.child("HomeSphere")
                         .child("Home_Light")
                         .child(path)
        
        // Read current value
        bulbRef.observeSingleEvent(of: .value) { snapshot in
            
            if let currentValue = snapshot.value as? String {
                
                let newValue = (currentValue == "ON") ? "OFF" : "ON"
                
                bulbRef.setValue(newValue)
                
                print("\(path) changed to \(newValue)")
            }
        }
    }
}
