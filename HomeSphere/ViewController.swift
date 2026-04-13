//
//  ViewController.swift
//  HomeSphere
//
//  Created by CU_Student21 on 02/04/26.
//

import UIKit
import FirebaseAuth

class ViewController: UIViewController {
    
    @IBOutlet weak var Email: UITextField!
    @IBOutlet weak var Password: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func LoginAuth(_ sender: UIButton) {
        guard let email = Email.text, !email.isEmpty,
                  let password = Password.text, !password.isEmpty else {
                print("Email or Password is empty")
                return
            }
            
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                
                if let error = error {
                    print("Login Error: \(error.localizedDescription)")
                } else {
                    print("Login Successful ")
                    DispatchQueue.main.async {
                        let storyboard = UIStoryboard(name: "Main", bundle: nil)
                        let tabBarVC = storyboard.instantiateViewController(withIdentifier: "MainTabBarController")
                            
                            // Switch root (BEST WAY)
                        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                            let sceneDelegate = windowScene.delegate as? SceneDelegate {
                                
                            sceneDelegate.window?.rootViewController = tabBarVC
                            sceneDelegate.window?.makeKeyAndVisible()
                        }
                    }
                }
            }
        }
    }
