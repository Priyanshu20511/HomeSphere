//
//  SecondViewController.swift
//  HomeSphere
//
//  Created by CU_Student21 on 02/04/26.
//

import UIKit
import FirebaseAuth

class SecondViewController: UIViewController {

    @IBOutlet weak var Username: UITextField!
    @IBOutlet weak var Email: UITextField!
    @IBOutlet weak var Contact: UITextField!
    @IBOutlet weak var Password: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }

    @IBAction func SignUp(_ sender: UIButton) {
        guard let email = Email.text,
                  let password = Password.text,
                  let username = Username.text,
                  let contact = Contact.text,
                  !email.isEmpty,
                  !password.isEmpty,
                  !username.isEmpty,
                  !contact.isEmpty else {
                
                print("⚠️ Please fill all fields")
                return
            }
            
            // Firebase Sign Up
            Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
                
                if let error = error {
                    print("❌ Error: \(error.localizedDescription)")
                    return
                }
                
                // Success
                print("✅ User created successfully")
                
                // Optional: Save additional user data (username, contact) in Firebase Firestore or Realtime DB
                
                // Example (just print for now)
                print("Username: \(username)")
                print("Contact: \(contact)")
                
                // Navigate to next screen (optional)
                // self.performSegue(withIdentifier: "goToHome", sender: nil)
            }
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
