//
//  LeftToRightSegue.swift
//  HomeSphere
//
//  Created by CU_Student21 on 03/04/26.
//

import Foundation
import UIKit

class LeftToRightSegue: UIStoryboardSegue {
    override func perform() {
        let sourceVC = self.source
        let destinationVC = self.destination
        
//        Push New View Controller
        sourceVC.view.superview?.insertSubview(destinationVC.view, aboveSubview: sourceVC.view)
//        Position
        destinationVC.view.frame = sourceVC.view.frame.offsetBy(dx: -sourceVC.view.frame.size.width, dy: 0)
        UIView.animate(withDuration: 0.3, animations: {
            destinationVC.view.frame = sourceVC.view.frame
        }){ _ in sourceVC.present(destinationVC, animated: false, completion: nil)}
    }
}
