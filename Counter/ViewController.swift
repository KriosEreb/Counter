//
//  ViewController.swift
//  Counter
//
//  Created by Артем Бобриков on 13.04.2026.
//

import UIKit

class ViewController: UIViewController {
    
    var count = 0

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var incrementButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "\(count)"
    }
    @IBAction func buttonDidTap(_ sender: Any) {
        count += 1
        counterLabel.text = "\(count)"
        
    }
}

