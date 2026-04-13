//
//  ViewController.swift
//  Counter
//
//  Created by Артем Бобриков on 13.04.2026.
//

import UIKit
import Foundation

class ViewController: UIViewController {
    
    var count = 0
    
    let debugDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = TimeZone(identifier: "Asia/Almaty")
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss:SSS"
        return formatter
    }()
    
    func nowDate() -> String {
        debugDateFormatter.string(from: Date())
    }

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var incrementButton: UIButton!
    @IBOutlet weak var decrementButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var historyTextView: UITextView!
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "\(count)"
//        decrementButton.isEnabled = false
//        decrementButton.backgroundColor = .systemGray2
        historyTextView.text = "История изменений:\n"
    }
    
    @IBAction func buttonDidTap(_ sender: UIButton) {
        switch sender {
        case incrementButton:
            count += 1
            historyTextView.text
                .append("[\(nowDate())]: значение изменено на +1\n")
        case decrementButton:
            
            if count <= 0 {
                historyTextView.text
                    .append("[\(nowDate())]: попытка уменьшить значение счётчика ниже 0\n")
                return
            } else {
                count -= 1
                historyTextView.text
                    .append("[\(nowDate())]: значение изменено на -1\n")
            }
            
        case resetButton:
            count = 0
            historyTextView.text
                .append("[\(nowDate())]: значение сброшено\n")
        default:
            break
        }
        
        counterLabel.text = "\(count)"
        
//        if count <= 0 {
//            decrementButton.isEnabled = false
//            decrementButton.backgroundColor = .systemGray2
//        } else {
//            decrementButton.isEnabled = true
//            decrementButton.backgroundColor = .systemBlue
//        }
    }
    
}

