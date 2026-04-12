//
//  ViewController.swift
//  Counter
//
//  Created by Артем Бобриков on 13.04.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var incrementButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "0"
    }
    @IBAction func buttonDidTap(_ sender: Any) {
        counterLabel.text = "\(Int(counterLabel.text!)! + 1)"
        
    }
}

